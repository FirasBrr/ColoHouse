import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'ColoHouse'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get navPost;

  /// No description provided for @navChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @drawerOpenMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get drawerOpenMenu;

  /// No description provided for @drawerHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get drawerHome;

  /// No description provided for @drawerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search housing'**
  String get drawerSearch;

  /// No description provided for @drawerPostListing.
  ///
  /// In en, this message translates to:
  /// **'Post a listing'**
  String get drawerPostListing;

  /// No description provided for @drawerMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get drawerMessages;

  /// No description provided for @drawerRoommates.
  ///
  /// In en, this message translates to:
  /// **'Compatible roommates'**
  String get drawerRoommates;

  /// No description provided for @drawerNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get drawerNotifications;

  /// No description provided for @drawerPreferences.
  ///
  /// In en, this message translates to:
  /// **'Roommate preferences'**
  String get drawerPreferences;

  /// No description provided for @drawerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get drawerSettings;

  /// No description provided for @drawerDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get drawerDarkMode;

  /// No description provided for @drawerLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get drawerLanguage;

  /// No description provided for @drawerLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get drawerLogout;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get languageTitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @themeSwitchToLight.
  ///
  /// In en, this message translates to:
  /// **'Switch to light mode'**
  String get themeSwitchToLight;

  /// No description provided for @themeSwitchToDark.
  ///
  /// In en, this message translates to:
  /// **'Switch to dark mode'**
  String get themeSwitchToDark;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get commonError;

  /// No description provided for @drawerProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get drawerProfile;

  /// No description provided for @adLabel.
  ///
  /// In en, this message translates to:
  /// **'Advertisement'**
  String get adLabel;

  /// No description provided for @postSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing published!'**
  String get postSuccessTitle;

  /// No description provided for @postSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Students can now find your place.'**
  String get postSuccessMessage;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Language of the app and of the notifications'**
  String get settingsLanguageSubtitle;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get validationRequired;

  /// No description provided for @validationFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String validationFieldRequired(String field);

  /// No description provided for @validationFieldTooLong.
  ///
  /// In en, this message translates to:
  /// **'{field} is too long'**
  String validationFieldTooLong(String field);

  /// No description provided for @validationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address (e.g. you@example.com)'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get validationPasswordLength;

  /// No description provided for @validationPasswordLetter.
  ///
  /// In en, this message translates to:
  /// **'Add at least one letter'**
  String get validationPasswordLetter;

  /// No description provided for @validationPasswordDigit.
  ///
  /// In en, this message translates to:
  /// **'Add at least one digit'**
  String get validationPasswordDigit;

  /// No description provided for @validationMinChars.
  ///
  /// In en, this message translates to:
  /// **'Use at least {min} characters'**
  String validationMinChars(int min);

  /// No description provided for @validationMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters'**
  String validationMaxChars(int max);

  /// No description provided for @validationWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number'**
  String get validationWholeNumber;

  /// No description provided for @validationMinValue.
  ///
  /// In en, this message translates to:
  /// **'Must be at least {min}'**
  String validationMinValue(int min);

  /// No description provided for @validationMaxValue.
  ///
  /// In en, this message translates to:
  /// **'Must be at most {max}'**
  String validationMaxValue(int max);

  /// No description provided for @validationDecimal.
  ///
  /// In en, this message translates to:
  /// **'Enter a number, e.g. 3.5'**
  String get validationDecimal;

  /// No description provided for @validationMoreThanZero.
  ///
  /// In en, this message translates to:
  /// **'Must be more than 0'**
  String get validationMoreThanZero;

  /// No description provided for @validationMaxKm.
  ///
  /// In en, this message translates to:
  /// **'Must be at most {max} km'**
  String validationMaxKm(int max);

  /// No description provided for @authFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get authFirstName;

  /// No description provided for @authLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get authLastName;

  /// No description provided for @aiSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search with AI'**
  String get aiSearchTooltip;

  /// No description provided for @aiSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search with AI'**
  String get aiSearchTitle;

  /// No description provided for @aiSearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Describe the place you want in your own words, in any language.'**
  String get aiSearchSubtitle;

  /// No description provided for @aiSearchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. a private room in Tunis under 400 TND for January'**
  String get aiSearchHint;

  /// No description provided for @aiSearchExample1.
  ///
  /// In en, this message translates to:
  /// **'Private room in Tunis under 400 TND'**
  String get aiSearchExample1;

  /// No description provided for @aiSearchExample2.
  ///
  /// In en, this message translates to:
  /// **'Cheapest studio in Sousse'**
  String get aiSearchExample2;

  /// No description provided for @aiSearchExample3.
  ///
  /// In en, this message translates to:
  /// **'Shared room available in January'**
  String get aiSearchExample3;

  /// No description provided for @aiSearchButton.
  ///
  /// In en, this message translates to:
  /// **'Find listings'**
  String get aiSearchButton;

  /// No description provided for @aiSearchLoading.
  ///
  /// In en, this message translates to:
  /// **'Understanding your search…'**
  String get aiSearchLoading;

  /// No description provided for @aiSearchApplied.
  ///
  /// In en, this message translates to:
  /// **'Filters set by AI. You can adjust them anytime.'**
  String get aiSearchApplied;

  /// No description provided for @aiSearchFallbackNotice.
  ///
  /// In en, this message translates to:
  /// **'AI is unavailable right now, a simple search was used.'**
  String get aiSearchFallbackNotice;

  /// No description provided for @aiExplainButton.
  ///
  /// In en, this message translates to:
  /// **'Explain this match with AI'**
  String get aiExplainButton;

  /// No description provided for @aiExplainLoading.
  ///
  /// In en, this message translates to:
  /// **'Writing the explanation…'**
  String get aiExplainLoading;

  /// No description provided for @aiExplainTitle.
  ///
  /// In en, this message translates to:
  /// **'AI explanation'**
  String get aiExplainTitle;

  /// No description provided for @aiExplainFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get aiExplainFallbackTitle;

  /// No description provided for @aiExplainDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The score is computed by ColoHouse. The AI only puts it into words.'**
  String get aiExplainDisclaimer;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server. Is the backend running?'**
  String get authErrorServerUnreachable;

  /// No description provided for @authErrorServerSlow.
  ///
  /// In en, this message translates to:
  /// **'The server is taking too long to answer. Try again.'**
  String get authErrorServerSlow;

  /// No description provided for @authErrorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Log in again.'**
  String get authErrorSessionExpired;

  /// No description provided for @authErrorGoogleNoToken.
  ///
  /// In en, this message translates to:
  /// **'Google did not return an ID token. Try again.'**
  String get authErrorGoogleNoToken;

  /// No description provided for @authErrorGoogleFailedCode.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed ({code}). Try again.'**
  String authErrorGoogleFailedCode(String code);

  /// No description provided for @authErrorGoogleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get authErrorGoogleFailed;

  /// No description provided for @authErrorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'This email address is not valid.'**
  String get authErrorInvalidEmail;

  /// No description provided for @authErrorUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get authErrorUserDisabled;

  /// No description provided for @authErrorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email. Log in instead.'**
  String get authErrorEmailInUse;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak (at least 6 characters).'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment and try again.'**
  String get authErrorTooManyRequests;

  /// No description provided for @authErrorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get authErrorNoInternet;

  /// No description provided for @authErrorOtherSignInMethod.
  ///
  /// In en, this message translates to:
  /// **'This email is already used with another sign-in method.'**
  String get authErrorOtherSignInMethod;

  /// No description provided for @authErrorMethodNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not enabled in Firebase.'**
  String get authErrorMethodNotEnabled;

  /// No description provided for @authErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Try again.'**
  String get authErrorFailed;

  /// No description provided for @authErrorSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Could not send the email. Try again.'**
  String get authErrorSendEmail;

  /// No description provided for @authErrorNoAccountForEmail.
  ///
  /// In en, this message translates to:
  /// **'No account uses this email.'**
  String get authErrorNoAccountForEmail;

  /// No description provided for @authLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue your housing search'**
  String get authLoginSubtitle;

  /// No description provided for @authTrustedPlatform.
  ///
  /// In en, this message translates to:
  /// **'TRUSTED HOUSING PLATFORM'**
  String get authTrustedPlatform;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogIn;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get authNoAccount;

  /// No description provided for @authRegisterLink.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegisterLink;

  /// No description provided for @authPrivacyProtected.
  ///
  /// In en, this message translates to:
  /// **'Your Privacy & Identity Protected'**
  String get authPrivacyProtected;

  /// No description provided for @authVerifyEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Verify your email first'**
  String get authVerifyEmailFirst;

  /// No description provided for @authResetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, a reset link is on its way.'**
  String authResetLinkSent(String email);

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authRegisterTagline.
  ///
  /// In en, this message translates to:
  /// **'SHARED LIVING, SIMPLIFIED'**
  String get authRegisterTagline;

  /// No description provided for @authRegisterHeading.
  ///
  /// In en, this message translates to:
  /// **'Join Colohouse'**
  String get authRegisterHeading;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find housing and roommates that fit you'**
  String get authRegisterSubtitle;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'8+ characters, a letter and a digit'**
  String get authPasswordHint;

  /// No description provided for @authPasswordWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get authPasswordWeak;

  /// No description provided for @authPasswordFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get authPasswordFair;

  /// No description provided for @authPasswordStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get authPasswordStrong;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter password'**
  String get authConfirmPasswordHint;

  /// No description provided for @authConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get authConfirmPasswordRequired;

  /// No description provided for @authPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get authPasswordsDoNotMatch;

  /// No description provided for @authVerifyInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email to get started'**
  String get authVerifyInfoTitle;

  /// No description provided for @authVerifyInfoBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send you a link to confirm your address, then you can find roommates and listings.'**
  String get authVerifyInfoBody;

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get authHaveAccount;

  /// No description provided for @authTermsNotice.
  ///
  /// In en, this message translates to:
  /// **'By registering, you agree to Colohouse Terms of Service and Community Guidelines.'**
  String get authTermsNotice;

  /// No description provided for @authSplashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find your next home'**
  String get authSplashSubtitle;

  /// No description provided for @authSplashTagline.
  ///
  /// In en, this message translates to:
  /// **'SHARED LIVING SIMPLIFIED'**
  String get authSplashTagline;

  /// No description provided for @authVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox'**
  String get authVerifyTitle;

  /// No description provided for @authVerifySentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to'**
  String get authVerifySentTo;

  /// No description provided for @authVerifyYourEmail.
  ///
  /// In en, this message translates to:
  /// **'your email address'**
  String get authVerifyYourEmail;

  /// No description provided for @authVerifyStep1.
  ///
  /// In en, this message translates to:
  /// **'Open the email from Colohouse (check your spam folder too).'**
  String get authVerifyStep1;

  /// No description provided for @authVerifyStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap the verification link inside.'**
  String get authVerifyStep2;

  /// No description provided for @authVerifyStep3.
  ///
  /// In en, this message translates to:
  /// **'Come back here and tap \"{button}\".'**
  String authVerifyStep3(String button);

  /// No description provided for @authVerifiedButton.
  ///
  /// In en, this message translates to:
  /// **'I\'ve verified my email'**
  String get authVerifiedButton;

  /// No description provided for @authUseAnotherAccount.
  ///
  /// In en, this message translates to:
  /// **'Use another account'**
  String get authUseAnotherAccount;

  /// No description provided for @authResendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get authResendEmail;

  /// No description provided for @authResendEmailIn.
  ///
  /// In en, this message translates to:
  /// **'Resend email in {seconds}s'**
  String authResendEmailIn(int seconds);

  /// No description provided for @authEmailNotVerifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Your email is not verified yet. Click the link in the email.'**
  String get authEmailNotVerifiedYet;

  /// No description provided for @authVerificationEmailResent.
  ///
  /// In en, this message translates to:
  /// **'A new verification email is on its way.'**
  String get authVerificationEmailResent;

  /// No description provided for @authResetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get authResetPasswordTitle;

  /// No description provided for @authResetPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we\'ll send you a link to choose a new password.'**
  String get authResetPasswordBody;

  /// No description provided for @authSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get authSendLink;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get authConnecting;

  /// No description provided for @authOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get authOr;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingWithName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String homeGreetingWithName(String greeting, String name);

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s happening near you'**
  String get homeSubtitle;

  /// No description provided for @homeRecentListings.
  ///
  /// In en, this message translates to:
  /// **'Recent Listings'**
  String get homeRecentListings;

  /// No description provided for @homeListingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load listings.'**
  String get homeListingsLoadError;

  /// No description provided for @homeNoListingsTitle.
  ///
  /// In en, this message translates to:
  /// **'No listings yet'**
  String get homeNoListingsTitle;

  /// No description provided for @homeNoListingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Be the first to post a room!'**
  String get homeNoListingsSubtitle;

  /// No description provided for @homePotentialRoommates.
  ///
  /// In en, this message translates to:
  /// **'Potential roommates'**
  String get homePotentialRoommates;

  /// No description provided for @homeSearchBarHint.
  ///
  /// In en, this message translates to:
  /// **'Search housing, areas, or roommates…'**
  String get homeSearchBarHint;

  /// No description provided for @homeActionBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get homeActionBrowse;

  /// No description provided for @homeRoommates.
  ///
  /// In en, this message translates to:
  /// **'Roommates'**
  String get homeRoommates;

  /// No description provided for @homeActionPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get homeActionPost;

  /// No description provided for @homeActionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get homeActionPreferences;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeVerificationMessage.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile to get verified and unlock all features.'**
  String get homeVerificationMessage;

  /// No description provided for @homeVerificationFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get homeVerificationFix;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search rooms, areas...'**
  String get homeSearchHint;

  /// No description provided for @homeTabRooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms & Homes'**
  String get homeTabRooms;

  /// No description provided for @homePlacesFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No places found} =1{1 place found} other{{count} places found}}'**
  String homePlacesFound(int count);

  /// No description provided for @homeSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get homeSearching;

  /// No description provided for @homeClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get homeClearFilters;

  /// No description provided for @homeFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get homeFilters;

  /// No description provided for @homeViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get homeViewList;

  /// No description provided for @homeViewMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get homeViewMap;

  /// No description provided for @homeNoMatchingListings.
  ///
  /// In en, this message translates to:
  /// **'No listings match these filters.'**
  String get homeNoMatchingListings;

  /// No description provided for @homeNoListingsFound.
  ///
  /// In en, this message translates to:
  /// **'No listings found.'**
  String get homeNoListingsFound;

  /// No description provided for @homePostSelectCity.
  ///
  /// In en, this message translates to:
  /// **'Please select a city'**
  String get homePostSelectCity;

  /// No description provided for @homePostPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one photo'**
  String get homePostPhotoRequired;

  /// No description provided for @homePostTitle.
  ///
  /// In en, this message translates to:
  /// **'Post a Listing'**
  String get homePostTitle;

  /// No description provided for @homePostPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get homePostPhotos;

  /// No description provided for @homePostPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'First photo will be the cover'**
  String get homePostPhotosHint;

  /// No description provided for @homePostCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get homePostCover;

  /// No description provided for @homePostAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get homePostAddPhoto;

  /// No description provided for @homePostDetails.
  ///
  /// In en, this message translates to:
  /// **'Listing Details'**
  String get homePostDetails;

  /// No description provided for @homePostTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get homePostTitleLabel;

  /// No description provided for @homePostTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sunny private room'**
  String get homePostTitleHint;

  /// No description provided for @homePostDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get homePostDescription;

  /// No description provided for @homePostRent.
  ///
  /// In en, this message translates to:
  /// **'Rent (TND)'**
  String get homePostRent;

  /// No description provided for @homePostDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit (TND)'**
  String get homePostDeposit;

  /// No description provided for @homeRoomType.
  ///
  /// In en, this message translates to:
  /// **'Room type'**
  String get homeRoomType;

  /// No description provided for @homeRoomPrivateRoom.
  ///
  /// In en, this message translates to:
  /// **'Private room'**
  String get homeRoomPrivateRoom;

  /// No description provided for @homeRoomSharedRoom.
  ///
  /// In en, this message translates to:
  /// **'Shared room'**
  String get homeRoomSharedRoom;

  /// No description provided for @homeRoomPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get homeRoomPrivate;

  /// No description provided for @homeRoomShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get homeRoomShared;

  /// No description provided for @homeRoomStudio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get homeRoomStudio;

  /// No description provided for @homePostAvailableFrom.
  ///
  /// In en, this message translates to:
  /// **'Available from'**
  String get homePostAvailableFrom;

  /// No description provided for @homePostLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get homePostLocation;

  /// No description provided for @homeCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get homeCity;

  /// No description provided for @homeCitiesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load cities.'**
  String get homeCitiesLoadError;

  /// No description provided for @homePostAddress.
  ///
  /// In en, this message translates to:
  /// **'Exact Address'**
  String get homePostAddress;

  /// No description provided for @homePostAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Street name, building...'**
  String get homePostAddressHint;

  /// No description provided for @homePostPinpoint.
  ///
  /// In en, this message translates to:
  /// **'Pinpoint the exact location:'**
  String get homePostPinpoint;

  /// No description provided for @homePostRules.
  ///
  /// In en, this message translates to:
  /// **'House Rules'**
  String get homePostRules;

  /// No description provided for @homePostRulesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. No smoking, no pets, quiet after 10 PM...'**
  String get homePostRulesHint;

  /// No description provided for @homePostPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish Listing'**
  String get homePostPublish;

  /// No description provided for @homeCardAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available {date}'**
  String homeCardAvailable(String date);

  /// No description provided for @homeCardVerifiedHost.
  ///
  /// In en, this message translates to:
  /// **'Verified Host'**
  String get homeCardVerifiedHost;

  /// No description provided for @homeCardSharedBath.
  ///
  /// In en, this message translates to:
  /// **'Shared Bath'**
  String get homeCardSharedBath;

  /// No description provided for @homePerMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get homePerMonth;

  /// No description provided for @homeCardUtilitiesIncluded.
  ///
  /// In en, this message translates to:
  /// **'All utilities included'**
  String get homeCardUtilitiesIncluded;

  /// No description provided for @homeCardExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get homeCardExplore;

  /// No description provided for @homeFilterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get homeFilterAny;

  /// No description provided for @homeFilterRentError.
  ///
  /// In en, this message translates to:
  /// **'Min rent must be lower than max rent'**
  String get homeFilterRentError;

  /// No description provided for @homeFilterAnyCity.
  ///
  /// In en, this message translates to:
  /// **'Any city'**
  String get homeFilterAnyCity;

  /// No description provided for @homeFilterMonthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent (TND)'**
  String get homeFilterMonthlyRent;

  /// No description provided for @homeFilterMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get homeFilterMin;

  /// No description provided for @homeFilterMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get homeFilterMax;

  /// No description provided for @homeFilterNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get homeFilterNoLimit;

  /// No description provided for @homeFilterAvailableBy.
  ///
  /// In en, this message translates to:
  /// **'Available by'**
  String get homeFilterAvailableBy;

  /// No description provided for @homeFilterAnyDate.
  ///
  /// In en, this message translates to:
  /// **'Any date'**
  String get homeFilterAnyDate;

  /// No description provided for @homeFilterDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get homeFilterDistance;

  /// No description provided for @homeFilterChooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose a city to search by distance'**
  String get homeFilterChooseCity;

  /// No description provided for @homeFilterAnyDistance.
  ///
  /// In en, this message translates to:
  /// **'Any distance'**
  String get homeFilterAnyDistance;

  /// No description provided for @homeFilterWithinKm.
  ///
  /// In en, this message translates to:
  /// **'Within {km} km of the city center'**
  String homeFilterWithinKm(int km);

  /// No description provided for @homeKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String homeKm(String km);

  /// No description provided for @homeFilterSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get homeFilterSortBy;

  /// No description provided for @homeSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get homeSortNewest;

  /// No description provided for @homeSortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get homeSortPriceLow;

  /// No description provided for @homeSortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get homeSortPriceHigh;

  /// No description provided for @homeSortDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance from city center'**
  String get homeSortDistance;

  /// No description provided for @homeFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get homeFilterReset;

  /// No description provided for @homeFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get homeFilterApply;

  /// No description provided for @homeMapAttribution.
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap contributors'**
  String get homeMapAttribution;

  /// No description provided for @homeMapNoResults.
  ///
  /// In en, this message translates to:
  /// **'No listings match your search.'**
  String get homeMapNoResults;

  /// No description provided for @homeMapMissingLocation.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing has no location and is only in the list.} other{{count} listings have no location and are only in the list.}}'**
  String homeMapMissingLocation(int count);

  /// No description provided for @homeMapPlacesAtSpot.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place at this spot} other{{count} places at this spot}}'**
  String homeMapPlacesAtSpot(int count);

  /// No description provided for @listingSendApplicationTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Application'**
  String get listingSendApplicationTitle;

  /// No description provided for @listingSendApplicationMessage.
  ///
  /// In en, this message translates to:
  /// **'Send a message to {name} to ask for this room.'**
  String listingSendApplicationMessage(String name);

  /// No description provided for @listingApplicationHint.
  ///
  /// In en, this message translates to:
  /// **'Hi, I am interested...'**
  String get listingApplicationHint;

  /// No description provided for @listingApplyNow.
  ///
  /// In en, this message translates to:
  /// **'Apply Now'**
  String get listingApplyNow;

  /// No description provided for @listingApplicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent successfully!'**
  String get listingApplicationSent;

  /// No description provided for @listingDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Listing?'**
  String get listingDeleteTitle;

  /// No description provided for @listingDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This will hide the listing from the search. You cannot undo this.'**
  String get listingDeleteMessage;

  /// No description provided for @listingDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get listingDelete;

  /// No description provided for @listingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted'**
  String get listingDeleted;

  /// No description provided for @listingEditPauseMenu.
  ///
  /// In en, this message translates to:
  /// **'Edit / Pause Listing'**
  String get listingEditPauseMenu;

  /// No description provided for @listingDeleteMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete Listing'**
  String get listingDeleteMenu;

  /// No description provided for @listingPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String listingPhotoCount(int count);

  /// No description provided for @listingVerifiedHost.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED HOST'**
  String get listingVerifiedHost;

  /// No description provided for @listingPerMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get listingPerMonth;

  /// No description provided for @listingPerMonthShort.
  ///
  /// In en, this message translates to:
  /// **'/ mo'**
  String get listingPerMonthShort;

  /// No description provided for @listingUtilitiesIncluded.
  ///
  /// In en, this message translates to:
  /// **'Utilities included'**
  String get listingUtilitiesIncluded;

  /// No description provided for @listingRefundableDeposit.
  ///
  /// In en, this message translates to:
  /// **'Refundable Deposit'**
  String get listingRefundableDeposit;

  /// No description provided for @listingAvailableFrom.
  ///
  /// In en, this message translates to:
  /// **'Available {date}'**
  String listingAvailableFrom(String date);

  /// No description provided for @listingDistanceAway.
  ///
  /// In en, this message translates to:
  /// **'{distance} km away'**
  String listingDistanceAway(String distance);

  /// No description provided for @listingAboutPlace.
  ///
  /// In en, this message translates to:
  /// **'About this place'**
  String get listingAboutPlace;

  /// No description provided for @listingPhotoGallery.
  ///
  /// In en, this message translates to:
  /// **'Photo Gallery'**
  String get listingPhotoGallery;

  /// No description provided for @listingHouseRules.
  ///
  /// In en, this message translates to:
  /// **'House Rules'**
  String get listingHouseRules;

  /// No description provided for @listingNeighborhood.
  ///
  /// In en, this message translates to:
  /// **'Neighborhood'**
  String get listingNeighborhood;

  /// No description provided for @listingHostName.
  ///
  /// In en, this message translates to:
  /// **'Host: {name}'**
  String listingHostName(String name);

  /// No description provided for @listingSending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get listingSending;

  /// No description provided for @listingApplyAgain.
  ///
  /// In en, this message translates to:
  /// **'Apply Again'**
  String get listingApplyAgain;

  /// No description provided for @listingPreviousRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Your previous request was declined by the host.'**
  String get listingPreviousRequestDeclined;

  /// No description provided for @listingPreviousRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'You cancelled your previous request.'**
  String get listingPreviousRequestCancelled;

  /// No description provided for @listingPreviousRequestStatus.
  ///
  /// In en, this message translates to:
  /// **'Your previous request was {status}.'**
  String listingPreviousRequestStatus(String status);

  /// No description provided for @listingRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Request PENDING'**
  String get listingRequestPending;

  /// No description provided for @listingRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request ACCEPTED'**
  String get listingRequestAccepted;

  /// No description provided for @listingRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request DECLINED'**
  String get listingRequestDeclined;

  /// No description provided for @listingRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request CANCELLED'**
  String get listingRequestCancelled;

  /// No description provided for @listingRequestStatus.
  ///
  /// In en, this message translates to:
  /// **'Request {status}'**
  String listingRequestStatus(String status);

  /// No description provided for @listingRoomPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private room'**
  String get listingRoomPrivate;

  /// No description provided for @listingRoomShared.
  ///
  /// In en, this message translates to:
  /// **'Shared room'**
  String get listingRoomShared;

  /// No description provided for @listingRoomStudio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get listingRoomStudio;

  /// No description provided for @listingDeletePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Photo?'**
  String get listingDeletePhotoTitle;

  /// No description provided for @listingDeletePhotoMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this photo?'**
  String get listingDeletePhotoMessage;

  /// No description provided for @listingPhotoDeleted.
  ///
  /// In en, this message translates to:
  /// **'Photo deleted'**
  String get listingPhotoDeleted;

  /// No description provided for @listingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Listing updated!'**
  String get listingUpdated;

  /// No description provided for @listingEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Listing'**
  String get listingEditTitle;

  /// No description provided for @listingCurrentPhotos.
  ///
  /// In en, this message translates to:
  /// **'Current Photos'**
  String get listingCurrentPhotos;

  /// No description provided for @listingRemovePhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the X to remove a photo'**
  String get listingRemovePhotoHint;

  /// No description provided for @listingCoverBadge.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get listingCoverBadge;

  /// No description provided for @listingActiveToggle.
  ///
  /// In en, this message translates to:
  /// **'Listing is Active'**
  String get listingActiveToggle;

  /// No description provided for @listingActiveToggleHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off to pause and hide from search'**
  String get listingActiveToggleHint;

  /// No description provided for @listingTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Listing Title'**
  String get listingTitleLabel;

  /// No description provided for @listingDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get listingDescriptionLabel;

  /// No description provided for @listingRentLabel.
  ///
  /// In en, this message translates to:
  /// **'Rent (TND)'**
  String get listingRentLabel;

  /// No description provided for @listingDepositLabel.
  ///
  /// In en, this message translates to:
  /// **'Deposit (TND)'**
  String get listingDepositLabel;

  /// No description provided for @listingAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Exact Address'**
  String get listingAddressLabel;

  /// No description provided for @listingSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get listingSaveChanges;

  /// No description provided for @profileMyProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileMyProfile;

  /// No description provided for @profileEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditProfile;

  /// No description provided for @profileYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profileYourName;

  /// No description provided for @profilePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal info'**
  String get profilePersonalInfo;

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profilePhone;

  /// No description provided for @profileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profileBio;

  /// No description provided for @profileBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get profileBackground;

  /// No description provided for @profileInstitution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get profileInstitution;

  /// No description provided for @profileOccupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get profileOccupation;

  /// No description provided for @profileCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get profileCity;

  /// No description provided for @profileNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get profileNotSet;

  /// No description provided for @profileErrorDetail.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String profileErrorDetail(String error);

  /// No description provided for @profileMyListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get profileMyListings;

  /// No description provided for @profileListingActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get profileListingActive;

  /// No description provided for @profileListingPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get profileListingPaused;

  /// No description provided for @profileListingClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get profileListingClosed;

  /// No description provided for @profileSettingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Settings & privacy'**
  String get profileSettingsPrivacy;

  /// No description provided for @profileFooterTagline.
  ///
  /// In en, this message translates to:
  /// **'Colohouse — Find your home'**
  String get profileFooterTagline;

  /// No description provided for @profileVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified account'**
  String get profileVerified;

  /// No description provided for @profileNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified — complete your profile'**
  String get profileNotVerified;

  /// No description provided for @profilePictureUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated!'**
  String get profilePictureUpdated;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @profileUnexpectedError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error: {error}'**
  String profileUnexpectedError(String error);

  /// No description provided for @profileAccountVerified.
  ///
  /// In en, this message translates to:
  /// **'Your account is verified.'**
  String get profileAccountVerified;

  /// No description provided for @profileVerificationHint.
  ///
  /// In en, this message translates to:
  /// **'Fill in your profile completely. An admin will review and verify your account.'**
  String get profileVerificationHint;

  /// No description provided for @profileTapToChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get profileTapToChangePhoto;

  /// No description provided for @profilePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get profilePhoneNumber;

  /// No description provided for @profileBioHint.
  ///
  /// In en, this message translates to:
  /// **'Tell others about yourself…'**
  String get profileBioHint;

  /// No description provided for @profileInstitutionLabel.
  ///
  /// In en, this message translates to:
  /// **'Institution / Organization (optional)'**
  String get profileInstitutionLabel;

  /// No description provided for @profileInstitutionHint.
  ///
  /// In en, this message translates to:
  /// **'Company, school, or leave blank'**
  String get profileInstitutionHint;

  /// No description provided for @profileOccupationLabel.
  ///
  /// In en, this message translates to:
  /// **'Occupation / Field (optional)'**
  String get profileOccupationLabel;

  /// No description provided for @profileOccupationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Engineer, Designer, Student'**
  String get profileOccupationHint;

  /// No description provided for @profileCitiesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load cities: {error}'**
  String profileCitiesLoadError(String error);

  /// No description provided for @profileCityOptional.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get profileCityOptional;

  /// No description provided for @profileCityNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get profileCityNone;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSaveChanges;

  /// No description provided for @profilePreferencesSaved.
  ///
  /// In en, this message translates to:
  /// **'Preferences saved'**
  String get profilePreferencesSaved;

  /// No description provided for @profileNoiseVeryQuiet.
  ///
  /// In en, this message translates to:
  /// **'Very quiet'**
  String get profileNoiseVeryQuiet;

  /// No description provided for @profileNoiseLow.
  ///
  /// In en, this message translates to:
  /// **'Low noise'**
  String get profileNoiseLow;

  /// No description provided for @profileNoiseModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get profileNoiseModerate;

  /// No description provided for @profileNoiseLively.
  ///
  /// In en, this message translates to:
  /// **'Lively'**
  String get profileNoiseLively;

  /// No description provided for @profileNoiseAny.
  ///
  /// In en, this message translates to:
  /// **'Any sound OK'**
  String get profileNoiseAny;

  /// No description provided for @profileCleanChilled.
  ///
  /// In en, this message translates to:
  /// **'Chilled'**
  String get profileCleanChilled;

  /// No description provided for @profileCleanCasual.
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get profileCleanCasual;

  /// No description provided for @profileCleanBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get profileCleanBalanced;

  /// No description provided for @profileCleanOrganized.
  ///
  /// In en, this message translates to:
  /// **'Organized'**
  String get profileCleanOrganized;

  /// No description provided for @profileCleanImmaculate.
  ///
  /// In en, this message translates to:
  /// **'Immaculate'**
  String get profileCleanImmaculate;

  /// No description provided for @profileSectionHousing.
  ///
  /// In en, this message translates to:
  /// **'Housing'**
  String get profileSectionHousing;

  /// No description provided for @profileBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget (per month)'**
  String get profileBudgetLabel;

  /// No description provided for @profileRoomTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferred room type'**
  String get profileRoomTypeLabel;

  /// No description provided for @profileNoPreference.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get profileNoPreference;

  /// No description provided for @profileRoomPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private room'**
  String get profileRoomPrivate;

  /// No description provided for @profileRoomShared.
  ///
  /// In en, this message translates to:
  /// **'Shared room'**
  String get profileRoomShared;

  /// No description provided for @profileRoomStudio.
  ///
  /// In en, this message translates to:
  /// **'Studio'**
  String get profileRoomStudio;

  /// No description provided for @profileMaxDistanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Max distance to city center (km)'**
  String get profileMaxDistanceLabel;

  /// No description provided for @profileSelectMoveInDate.
  ///
  /// In en, this message translates to:
  /// **'Select move-in date'**
  String get profileSelectMoveInDate;

  /// No description provided for @profileClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get profileClearDate;

  /// No description provided for @profileSectionLifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get profileSectionLifestyle;

  /// No description provided for @profileSleepScheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Sleep schedule'**
  String get profileSleepScheduleLabel;

  /// No description provided for @profileSleepEarly.
  ///
  /// In en, this message translates to:
  /// **'Early bird (wake before 7 AM)'**
  String get profileSleepEarly;

  /// No description provided for @profileSleepNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal (7 AM – 11 PM)'**
  String get profileSleepNormal;

  /// No description provided for @profileSleepLate.
  ///
  /// In en, this message translates to:
  /// **'Night owl (past midnight)'**
  String get profileSleepLate;

  /// No description provided for @profileNoiseTolerance.
  ///
  /// In en, this message translates to:
  /// **'Noise tolerance'**
  String get profileNoiseTolerance;

  /// No description provided for @profileNoiseMin.
  ///
  /// In en, this message translates to:
  /// **'Quiet'**
  String get profileNoiseMin;

  /// No description provided for @profileNoiseMax.
  ///
  /// In en, this message translates to:
  /// **'Loud OK'**
  String get profileNoiseMax;

  /// No description provided for @profileCleanliness.
  ///
  /// In en, this message translates to:
  /// **'Cleanliness'**
  String get profileCleanliness;

  /// No description provided for @profileCleanMin.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get profileCleanMin;

  /// No description provided for @profileCleanMax.
  ///
  /// In en, this message translates to:
  /// **'Very tidy'**
  String get profileCleanMax;

  /// No description provided for @profileLabelValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String profileLabelValue(String label, int value);

  /// No description provided for @profileSectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profileSectionPreferences;

  /// No description provided for @profileSmoker.
  ///
  /// In en, this message translates to:
  /// **'I smoke'**
  String get profileSmoker;

  /// No description provided for @profileSmokerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Includes tobacco and vaping'**
  String get profileSmokerSubtitle;

  /// No description provided for @profileAcceptsSmokers.
  ///
  /// In en, this message translates to:
  /// **'OK to live with a smoker'**
  String get profileAcceptsSmokers;

  /// No description provided for @profileAcceptsSmokersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open to flatmates who smoke'**
  String get profileAcceptsSmokersSubtitle;

  /// No description provided for @profileLookingForRoom.
  ///
  /// In en, this message translates to:
  /// **'Show me as looking for a room'**
  String get profileLookingForRoom;

  /// No description provided for @profileLookingForRoomSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visible to other people searching'**
  String get profileLookingForRoomSubtitle;

  /// No description provided for @profileSavePreferences.
  ///
  /// In en, this message translates to:
  /// **'Save preferences'**
  String get profileSavePreferences;

  /// No description provided for @profileDiscardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get profileDiscardChanges;

  /// No description provided for @profileDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get profileDeleteAccountTitle;

  /// No description provided for @profileDeleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and all your data. This cannot be undone.'**
  String get profileDeleteAccountMessage;

  /// No description provided for @profileDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profileDelete;

  /// No description provided for @profileDeleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete your account. Please try again.'**
  String get profileDeleteAccountError;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @profilePushEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable push notifications'**
  String get profilePushEnabled;

  /// No description provided for @profilePushEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts for requests and messages'**
  String get profilePushEnabledSubtitle;

  /// No description provided for @profileNotifyRequests.
  ///
  /// In en, this message translates to:
  /// **'Housing request updates'**
  String get profileNotifyRequests;

  /// No description provided for @profileNotifyRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Acceptances, declines, new requests'**
  String get profileNotifyRequestsSubtitle;

  /// No description provided for @profileNotifyMessages.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get profileNotifyMessages;

  /// No description provided for @profileNotifyMessagesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Direct chat notifications'**
  String get profileNotifyMessagesSubtitle;

  /// No description provided for @profilePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy first'**
  String get profilePrivacyTitle;

  /// No description provided for @profilePrivacyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your contact details stay private until you accept a connection.'**
  String get profilePrivacyMessage;

  /// No description provided for @profileDangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get profileDangerZone;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Removing your account will erase all your data. This action is permanent.'**
  String get profileDeleteAccountWarning;

  /// No description provided for @profileDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting…'**
  String get profileDeleting;

  /// No description provided for @profileDeleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get profileDeleteMyAccount;

  /// No description provided for @matchCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get matchCompatibilityTitle;

  /// No description provided for @matchUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'This profile isn\'t available'**
  String get matchUnavailableTitle;

  /// No description provided for @matchUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Only people looking for a room, or who share a housing request with you, can be viewed.'**
  String get matchUnavailableMessage;

  /// No description provided for @matchGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get matchGoBack;

  /// No description provided for @matchMemberFallback.
  ///
  /// In en, this message translates to:
  /// **'ColoHouse member'**
  String get matchMemberFallback;

  /// No description provided for @matchWhyThisScore.
  ///
  /// In en, this message translates to:
  /// **'Why this score'**
  String get matchWhyThisScore;

  /// No description provided for @matchScoreBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Score breakdown'**
  String get matchScoreBreakdown;

  /// No description provided for @matchBreakdownHint.
  ///
  /// In en, this message translates to:
  /// **'Points per criterion, 100 in total. A missing preference counts as half.'**
  String get matchBreakdownHint;

  /// No description provided for @matchAboutName.
  ///
  /// In en, this message translates to:
  /// **'About {name}'**
  String matchAboutName(String name);

  /// No description provided for @matchAboutThem.
  ///
  /// In en, this message translates to:
  /// **'About them'**
  String get matchAboutThem;

  /// No description provided for @matchReasonSmoking.
  ///
  /// In en, this message translates to:
  /// **'Your smoking habits don\'t match'**
  String get matchReasonSmoking;

  /// No description provided for @matchReasonBudget.
  ///
  /// In en, this message translates to:
  /// **'Your budgets are more than 30 % apart'**
  String get matchReasonBudget;

  /// No description provided for @matchReasonMoveInDate.
  ///
  /// In en, this message translates to:
  /// **'Your move-in dates are more than 60 days apart'**
  String get matchReasonMoveInDate;

  /// No description provided for @matchReasonNotLooking.
  ///
  /// In en, this message translates to:
  /// **'They aren\'t looking for a room right now'**
  String get matchReasonNotLooking;

  /// No description provided for @matchReasonDefault.
  ///
  /// In en, this message translates to:
  /// **'Some of your must-haves don\'t match'**
  String get matchReasonDefault;

  /// No description provided for @matchNotCompatible.
  ///
  /// In en, this message translates to:
  /// **'Not a compatible roommate'**
  String get matchNotCompatible;

  /// No description provided for @matchLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load roommates'**
  String get matchLoadError;

  /// No description provided for @matchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No compatible roommates yet'**
  String get matchEmptyTitle;

  /// No description provided for @matchEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Fill in your lifestyle preferences and turn on \'Looking for a room\' so others can find you too.'**
  String get matchEmptyMessage;

  /// No description provided for @matchSetPreferences.
  ///
  /// In en, this message translates to:
  /// **'Set my preferences'**
  String get matchSetPreferences;

  /// No description provided for @matchListHeader.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 compatible roommate · best first} other{{count} compatible roommates · best first}}'**
  String matchListHeader(int count);

  /// No description provided for @matchPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get matchPreferences;

  /// No description provided for @matchNoMatchesYet.
  ///
  /// In en, this message translates to:
  /// **'No matches yet'**
  String get matchNoMatchesYet;

  /// No description provided for @matchNoMatchesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in your lifestyle preferences to meet compatible roommates.'**
  String get matchNoMatchesSubtitle;

  /// No description provided for @matchSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get matchSetUp;

  /// No description provided for @matchGreat.
  ///
  /// In en, this message translates to:
  /// **'Great match'**
  String get matchGreat;

  /// No description provided for @matchGood.
  ///
  /// In en, this message translates to:
  /// **'Good match'**
  String get matchGood;

  /// No description provided for @matchLow.
  ///
  /// In en, this message translates to:
  /// **'Low match'**
  String get matchLow;

  /// No description provided for @matchScoreSemantics.
  ///
  /// In en, this message translates to:
  /// **'Compatibility {score} out of 100'**
  String matchScoreSemantics(int score);

  /// No description provided for @matchCaption.
  ///
  /// In en, this message translates to:
  /// **'match'**
  String get matchCaption;

  /// No description provided for @matchCriterionBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get matchCriterionBudget;

  /// No description provided for @matchCriterionSleepSchedule.
  ///
  /// In en, this message translates to:
  /// **'Sleep schedule'**
  String get matchCriterionSleepSchedule;

  /// No description provided for @matchCriterionCleanliness.
  ///
  /// In en, this message translates to:
  /// **'Cleanliness'**
  String get matchCriterionCleanliness;

  /// No description provided for @matchCriterionNoiseTolerance.
  ///
  /// In en, this message translates to:
  /// **'Noise tolerance'**
  String get matchCriterionNoiseTolerance;

  /// No description provided for @matchCriterionSmoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking'**
  String get matchCriterionSmoking;

  /// No description provided for @matchCriterionDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get matchCriterionDistance;

  /// No description provided for @matchPoints.
  ///
  /// In en, this message translates to:
  /// **'{points} / {max} pts'**
  String matchPoints(String points, int max);

  /// No description provided for @matchNotFilledYet.
  ///
  /// In en, this message translates to:
  /// **'Not filled in yet (counted as half)'**
  String get matchNotFilledYet;

  /// No description provided for @matchDistanceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Distance: Unknown'**
  String get matchDistanceUnknown;

  /// No description provided for @matchSameCity.
  ///
  /// In en, this message translates to:
  /// **'Same city'**
  String get matchSameCity;

  /// No description provided for @matchDistanceBetweenCities.
  ///
  /// In en, this message translates to:
  /// **'Distance between your cities: {km} km'**
  String matchDistanceBetweenCities(String km);

  /// No description provided for @matchYouThem.
  ///
  /// In en, this message translates to:
  /// **'You: {you} · Them: {them}'**
  String matchYouThem(String you, String them);

  /// No description provided for @matchNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get matchNotSet;

  /// No description provided for @matchBudgetPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} / month'**
  String matchBudgetPerMonth(String amount);

  /// No description provided for @matchSleepEarly.
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get matchSleepEarly;

  /// No description provided for @matchSleepNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get matchSleepNormal;

  /// No description provided for @matchSleepLate.
  ///
  /// In en, this message translates to:
  /// **'Night owl'**
  String get matchSleepLate;

  /// No description provided for @matchSmoker.
  ///
  /// In en, this message translates to:
  /// **'Smoker'**
  String get matchSmoker;

  /// No description provided for @matchNonSmoker.
  ///
  /// In en, this message translates to:
  /// **'Non-smoker'**
  String get matchNonSmoker;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chatTitle;

  /// No description provided for @chatTabMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatTabMessages;

  /// No description provided for @chatTabRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get chatTabRequests;

  /// No description provided for @chatTabSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatTabSent;

  /// No description provided for @chatMember.
  ///
  /// In en, this message translates to:
  /// **'ColoHouse member'**
  String get chatMember;

  /// No description provided for @chatToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chatToday;

  /// No description provided for @chatYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatYesterday;

  /// No description provided for @chatTimeNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get chatTimeNow;

  /// No description provided for @chatTimeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String chatTimeMinutes(int count);

  /// No description provided for @chatTimeHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String chatTimeHours(int count);

  /// No description provided for @chatStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get chatStatusPending;

  /// No description provided for @chatStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get chatStatusAccepted;

  /// No description provided for @chatStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get chatStatusDeclined;

  /// No description provided for @chatStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get chatStatusCancelled;

  /// No description provided for @chatStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get chatStatusCompleted;

  /// No description provided for @chatMessageCopied.
  ///
  /// In en, this message translates to:
  /// **'Message copied'**
  String get chatMessageCopied;

  /// No description provided for @chatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get chatSending;

  /// No description provided for @chatRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatRead;

  /// No description provided for @chatComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get chatComposerHint;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// No description provided for @chatOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open this chat. Try again.'**
  String get chatOpenError;

  /// No description provided for @chatUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This chat is no longer available'**
  String get chatUnavailable;

  /// No description provided for @chatBackToChats.
  ///
  /// In en, this message translates to:
  /// **'Back to my chats'**
  String get chatBackToChats;

  /// No description provided for @chatLoginAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in again to chat'**
  String get chatLoginAgainTitle;

  /// No description provided for @chatLoginAgainMessage.
  ///
  /// In en, this message translates to:
  /// **'The chat needs a login with your email or Google account. Log out, then log in again with email or Google.'**
  String get chatLoginAgainMessage;

  /// No description provided for @chatLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get chatLogOut;

  /// No description provided for @chatNoAccess.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this chat. Log out and log in again, then retry.'**
  String get chatNoAccess;

  /// No description provided for @chatMessagesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the messages. Check your connection and try again.'**
  String get chatMessagesLoadError;

  /// No description provided for @chatMessageTooLong.
  ///
  /// In en, this message translates to:
  /// **'Your message is too long ({max} characters max).'**
  String chatMessageTooLong(int max);

  /// No description provided for @chatSendDenied.
  ///
  /// In en, this message translates to:
  /// **'You can\'t send messages in this chat. Log out and log in again.'**
  String get chatSendDenied;

  /// No description provided for @chatSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Message not sent. Check your connection and try again.'**
  String get chatSendFailed;

  /// No description provided for @chatSayHello.
  ///
  /// In en, this message translates to:
  /// **'Say hello 👋'**
  String get chatSayHello;

  /// No description provided for @chatStartConversation.
  ///
  /// In en, this message translates to:
  /// **'Start the conversation about \"{title}\".'**
  String chatStartConversation(String title);

  /// No description provided for @chatStartConversationWith.
  ///
  /// In en, this message translates to:
  /// **'Start the conversation with {name} about \"{title}\".'**
  String chatStartConversationWith(String name, String title);

  /// No description provided for @chatListLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your chats.'**
  String get chatListLoadError;

  /// No description provided for @chatNoConversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatNoConversations;

  /// No description provided for @chatNoConversationsMessage.
  ///
  /// In en, this message translates to:
  /// **'When a host accepts a request, your chat opens here.'**
  String get chatNoConversationsMessage;

  /// No description provided for @chatYouPrefix.
  ///
  /// In en, this message translates to:
  /// **'You: {message}'**
  String chatYouPrefix(String message);

  /// No description provided for @chatRequestsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your requests.'**
  String get chatRequestsLoadError;

  /// No description provided for @chatRequestsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get chatRequestsEmptyTitle;

  /// No description provided for @chatRequestsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'When someone asks for one of your rooms, the request shows up here.'**
  String get chatRequestsEmptyMessage;

  /// No description provided for @chatIncomingRequest.
  ///
  /// In en, this message translates to:
  /// **'INCOMING REQUEST'**
  String get chatIncomingRequest;

  /// No description provided for @chatActionRequired.
  ///
  /// In en, this message translates to:
  /// **'Action Required'**
  String get chatActionRequired;

  /// No description provided for @chatRequestFor.
  ///
  /// In en, this message translates to:
  /// **'Request for {title}'**
  String chatRequestFor(String title);

  /// No description provided for @chatRequestFrom.
  ///
  /// In en, this message translates to:
  /// **'From: {name}'**
  String chatRequestFrom(String name);

  /// No description provided for @chatReviewRequest.
  ///
  /// In en, this message translates to:
  /// **'Review Request'**
  String get chatReviewRequest;

  /// No description provided for @chatReceivedRequests.
  ///
  /// In en, this message translates to:
  /// **'RECEIVED REQUESTS'**
  String get chatReceivedRequests;

  /// No description provided for @chatWants.
  ///
  /// In en, this message translates to:
  /// **'Wants: {title}'**
  String chatWants(String title);

  /// No description provided for @chatDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chatDecline;

  /// No description provided for @chatAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get chatAccept;

  /// No description provided for @chatContactUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Contact Unlocked'**
  String get chatContactUnlocked;

  /// No description provided for @chatPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone: {phone}'**
  String chatPhone(String phone);

  /// No description provided for @chatAddress.
  ///
  /// In en, this message translates to:
  /// **'Address: {address}'**
  String chatAddress(String address);

  /// No description provided for @chatNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get chatNotAvailable;

  /// No description provided for @chatCompatibility.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get chatCompatibility;

  /// No description provided for @chatOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get chatOpenChat;

  /// No description provided for @chatRequestFromTitle.
  ///
  /// In en, this message translates to:
  /// **'Request from {name}'**
  String chatRequestFromTitle(String name);

  /// No description provided for @chatNoMessage.
  ///
  /// In en, this message translates to:
  /// **'No message.'**
  String get chatNoMessage;

  /// No description provided for @chatRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request accepted. You can now chat with {name}.'**
  String chatRequestAccepted(String name);

  /// No description provided for @chatRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request declined.'**
  String get chatRequestDeclined;

  /// No description provided for @chatAcceptSuccess.
  ///
  /// In en, this message translates to:
  /// **'Request accepted.'**
  String get chatAcceptSuccess;

  /// No description provided for @chatErrorDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String chatErrorDetails(String error);

  /// No description provided for @chatCancelRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request?'**
  String get chatCancelRequestTitle;

  /// No description provided for @chatCancelRequestMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to withdraw this request?'**
  String get chatCancelRequestMessage;

  /// No description provided for @chatNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get chatNo;

  /// No description provided for @chatYesCancel.
  ///
  /// In en, this message translates to:
  /// **'Yes, Cancel'**
  String get chatYesCancel;

  /// No description provided for @chatRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get chatRequestCancelled;

  /// No description provided for @chatSentLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your sent requests.'**
  String get chatSentLoadError;

  /// No description provided for @chatSentEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No sent requests'**
  String get chatSentEmptyTitle;

  /// No description provided for @chatSentEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'When you request a room, it will appear here.'**
  String get chatSentEmptyMessage;

  /// No description provided for @chatRequestTo.
  ///
  /// In en, this message translates to:
  /// **'To: {name}'**
  String chatRequestTo(String name);

  /// No description provided for @chatRequestAcceptedBadge.
  ///
  /// In en, this message translates to:
  /// **'Request Accepted!'**
  String get chatRequestAcceptedBadge;

  /// No description provided for @chatCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get chatCancelRequest;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notifMarkAllRead;

  /// No description provided for @notifAllMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read'**
  String get notifAllMarkedRead;

  /// No description provided for @notifToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notifToday;

  /// No description provided for @notifEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notifEarlier;

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifEmptyTitle;

  /// No description provided for @notifEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'New housing requests, answers to your requests and new messages will show up here.'**
  String get notifEmptyMessage;

  /// No description provided for @notifLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your notifications'**
  String get notifLoadError;

  /// No description provided for @notifJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get notifJustNow;

  /// No description provided for @notifMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min ago} other{{count} min ago}}'**
  String notifMinutesAgo(int count);

  /// No description provided for @notifHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 h ago} other{{count} h ago}}'**
  String notifHoursAgo(int count);

  /// No description provided for @notifYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get notifYesterday;

  /// No description provided for @notifBellUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Notifications (1 unread)} other{Notifications ({count} unread)}}'**
  String notifBellUnread(int count);

  /// No description provided for @listingAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get listingAddPhotos;

  /// No description provided for @listingPhotosAdded.
  ///
  /// In en, this message translates to:
  /// **'Photos added'**
  String get listingPhotosAdded;

  /// No description provided for @aiDraftButton.
  ///
  /// In en, this message translates to:
  /// **'Write my listing with AI'**
  String get aiDraftButton;

  /// No description provided for @aiDraftAgain.
  ///
  /// In en, this message translates to:
  /// **'Write it again'**
  String get aiDraftAgain;

  /// No description provided for @aiDraftSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gemini looks at your photos and fills in the form for you. You check it before publishing.'**
  String get aiDraftSubtitle;

  /// No description provided for @aiDraftLoading.
  ///
  /// In en, this message translates to:
  /// **'Gemini is looking at your photos…'**
  String get aiDraftLoading;

  /// No description provided for @aiDraftDone.
  ///
  /// In en, this message translates to:
  /// **'Filled in by AI from your photos. Check everything before publishing.'**
  String get aiDraftDone;

  /// No description provided for @aiDraftRent.
  ///
  /// In en, this message translates to:
  /// **'Suggested rent: {rent} TND, from {count, plural, =1{1 similar listing} other{{count} similar listings}}.'**
  String aiDraftRent(int rent, int count);

  /// No description provided for @aiDraftIncluded.
  ///
  /// In en, this message translates to:
  /// **'Included: {items}'**
  String aiDraftIncluded(String items);

  /// No description provided for @aiDraftNotRoom.
  ///
  /// In en, this message translates to:
  /// **'These photos don\'t show the inside of a room. Add photos of the room itself.'**
  String get aiDraftNotRoom;

  /// No description provided for @aiDraftUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI is unavailable right now. Fill in the form yourself.'**
  String get aiDraftUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
