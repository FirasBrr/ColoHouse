import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../l10n/app_localizations.dart';

/// Thrown when the password is right but the email address is not verified yet
/// (the app then shows the "check your inbox" screen).
class EmailNotVerifiedException implements Exception {
  const EmailNotVerifiedException();
}

/// The user closed the Google account picker: not an error, show nothing.
class SignInCancelled implements Exception {
  const SignInCancelled();
}

/// FirebaseAuth (email/password + Google). It only proves who the user is:
/// the Firebase ID token is then exchanged for our own JWT (POST /api/auth/firebase/).
class FirebaseAuthService {
  // "Web" OAuth client of the Firebase project (client_type 3 in google-services.json)
  static const _googleServerClientId =
      '647651381595-mjrfh82hqbt0sbp7urh9jefu6gghf6b4.apps.googleusercontent.com';

  fb.FirebaseAuth get _auth => fb.FirebaseAuth.instance;
  Future<void>? _googleReady;

  AppLocalizations get _l10n => lookupAppLocalizations(Locale(AppLanguage.current));

  /// Firebase uid of the signed-in user (needed by the chat), null if signed out.
  String? get uid => _auth.currentUser?.uid;

  String? get email => _auth.currentUser?.email;

  /// Email/password login. Returns the Firebase ID token.
  Future<String> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
      final user = credential.user!;
      if (!user.emailVerified) throw const EmailNotVerifiedException();
      return (await user.getIdToken())!;
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  /// Creates the Firebase account and sends the verification email.
  /// The name is also stored on the Firebase account: the backend uses it if the app loses the
  /// names typed at sign-up (verified later from another device...).
  Future<void> signUpWithEmail(String email, String password, {String? displayName}) async {
    final fb.UserCredential credential;
    try {
      credential = await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
    final user = credential.user!;
    try {
      if (displayName != null && displayName.isNotEmpty) await user.updateDisplayName(displayName);
    } catch (_) {}
    try {
      await user.sendEmailVerification();
    } catch (_) {
      // The account exists: the verify screen still opens and its "Resend email" button retries
    }
  }

  Future<void> resendVerificationEmail() async {
    final user = _auth.currentUser;
    if (user == null) throw AuthException(_l10n.authErrorSessionExpired);
    try {
      await user.sendEmailVerification();
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  /// After the user clicked the link in the email: a fresh ID token that says "verified",
  /// or null if the email is still not verified.
  Future<String?> verifiedIdToken() async {
    final user = _auth.currentUser;
    if (user == null) throw AuthException(_l10n.authErrorSessionExpired);
    try {
      await user.reload();
      final fresh = _auth.currentUser!;
      if (!fresh.emailVerified) return null;
      // true = new token: the cached one still says "not verified" for up to 1 hour
      return await fresh.getIdToken(true);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  /// Google Sign-In (account picker) -> Firebase. Returns the Firebase ID token.
  Future<String> signInWithGoogle() async {
    try {
      _googleReady ??= GoogleSignIn.instance.initialize(serverClientId: _googleServerClientId);
      await _googleReady;
      final account = await GoogleSignIn.instance.authenticate();
      final googleIdToken = account.authentication.idToken;
      if (googleIdToken == null) throw AuthException(_l10n.authErrorGoogleNoToken);
      final credential = await _auth.signInWithCredential(
        fb.GoogleAuthProvider.credential(idToken: googleIdToken),
      );
      return (await credential.user!.getIdToken())!;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) throw const SignInCancelled();
      throw AuthException(_l10n.authErrorGoogleFailedCode(e.code.name));
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  Future<void> signOut() async {
    if (_googleReady != null) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    await _auth.signOut();
  }

  /// Best effort when the account is deleted (Firebase may require a recent login).
  Future<void> deleteFirebaseUser() async {
    try {
      await _auth.currentUser?.delete();
    } catch (_) {}
  }

  String _message(fb.FirebaseAuthException e) {
    final l10n = _l10n;
    switch (e.code) {
      case 'invalid-email':
        return l10n.authErrorInvalidEmail;
      case 'user-disabled':
        return l10n.authErrorUserDisabled;
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
      case 'INVALID_LOGIN_CREDENTIALS':
        return l10n.authErrorInvalidCredentials;
      case 'email-already-in-use':
        return l10n.authErrorEmailInUse;
      case 'weak-password':
        return l10n.authErrorWeakPassword;
      case 'too-many-requests':
        return l10n.authErrorTooManyRequests;
      case 'network-request-failed':
        return l10n.authErrorNoInternet;
      case 'account-exists-with-different-credential':
        return l10n.authErrorOtherSignInMethod;
      case 'operation-not-allowed':
        return l10n.authErrorMethodNotEnabled;
      default:
        return l10n.authErrorFailed;
    }
  }
}
