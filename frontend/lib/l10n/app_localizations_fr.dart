// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'ColoHouse';

  @override
  String get navHome => 'Accueil';

  @override
  String get navSearch => 'Recherche';

  @override
  String get navPost => 'Publier';

  @override
  String get navChat => 'Messages';

  @override
  String get navProfile => 'Profil';

  @override
  String get drawerOpenMenu => 'Ouvrir le menu';

  @override
  String get drawerHome => 'Accueil';

  @override
  String get drawerSearch => 'Chercher un logement';

  @override
  String get drawerPostListing => 'Publier une annonce';

  @override
  String get drawerMessages => 'Messages';

  @override
  String get drawerRoommates => 'Colocataires compatibles';

  @override
  String get drawerNotifications => 'Notifications';

  @override
  String get drawerPreferences => 'Préférences de colocation';

  @override
  String get drawerSettings => 'Paramètres';

  @override
  String get drawerDarkMode => 'Mode sombre';

  @override
  String get drawerLanguage => 'Langue';

  @override
  String get drawerLogout => 'Se déconnecter';

  @override
  String get languageTitle => 'Choisir une langue';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get themeSwitchToLight => 'Passer au mode clair';

  @override
  String get themeSwitchToDark => 'Passer au mode sombre';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonError => 'Une erreur est survenue. Réessayez.';

  @override
  String get drawerProfile => 'Mon profil';

  @override
  String get adLabel => 'Publicité';

  @override
  String get postSuccessTitle => 'Annonce publiée !';

  @override
  String get postSuccessMessage =>
      'Les étudiants peuvent maintenant trouver votre logement.';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsLanguageSubtitle =>
      'Langue de l\'application et des notifications';

  @override
  String get validationRequired => 'Obligatoire';

  @override
  String validationFieldRequired(String field) {
    return '$field est obligatoire';
  }

  @override
  String validationFieldTooLong(String field) {
    return '$field est trop long';
  }

  @override
  String get validationEmailRequired => 'L\'e-mail est obligatoire';

  @override
  String get validationEmailInvalid =>
      'Saisissez une adresse e-mail valide (ex. vous@exemple.com)';

  @override
  String get validationPasswordRequired => 'Le mot de passe est obligatoire';

  @override
  String get validationPasswordLength => 'Utilisez au moins 8 caractères';

  @override
  String get validationPasswordLetter => 'Ajoutez au moins une lettre';

  @override
  String get validationPasswordDigit => 'Ajoutez au moins un chiffre';

  @override
  String validationMinChars(int min) {
    return 'Utilisez au moins $min caractères';
  }

  @override
  String validationMaxChars(int max) {
    return 'Utilisez au plus $max caractères';
  }

  @override
  String get validationWholeNumber => 'Saisissez un nombre entier';

  @override
  String validationMinValue(int min) {
    return 'Doit être au moins $min';
  }

  @override
  String validationMaxValue(int max) {
    return 'Doit être au plus $max';
  }

  @override
  String get validationDecimal => 'Saisissez un nombre, ex. 3,5';

  @override
  String get validationMoreThanZero => 'Doit être supérieur à 0';

  @override
  String validationMaxKm(int max) {
    return 'Doit être au plus $max km';
  }

  @override
  String get authFirstName => 'Prénom';

  @override
  String get authLastName => 'Nom';

  @override
  String get aiSearchTooltip => 'Rechercher avec l\'IA';

  @override
  String get aiSearchTitle => 'Rechercher avec l\'IA';

  @override
  String get aiSearchSubtitle =>
      'Décrivez le logement que vous voulez avec vos mots, dans n\'importe quelle langue.';

  @override
  String get aiSearchHint =>
      'ex. une chambre privée à Tunis à moins de 400 TND pour janvier';

  @override
  String get aiSearchExample1 => 'Chambre privée à Tunis à moins de 400 TND';

  @override
  String get aiSearchExample2 => 'Le studio le moins cher à Sousse';

  @override
  String get aiSearchExample3 => 'Chambre partagée disponible en janvier';

  @override
  String get aiSearchButton => 'Trouver des annonces';

  @override
  String get aiSearchLoading => 'Analyse de votre recherche…';

  @override
  String get aiSearchApplied =>
      'Filtres définis par l\'IA. Vous pouvez les modifier à tout moment.';

  @override
  String get aiSearchFallbackNotice =>
      'L\'IA n\'est pas disponible pour le moment, une recherche simple a été utilisée.';

  @override
  String get aiExplainButton => 'Expliquer cette compatibilité avec l\'IA';

  @override
  String get aiExplainLoading => 'Rédaction de l\'explication…';

  @override
  String get aiExplainTitle => 'Explication de l\'IA';

  @override
  String get aiExplainFallbackTitle => 'Résumé';

  @override
  String get aiExplainDisclaimer =>
      'Le score est calculé par ColoHouse. L\'IA ne fait que l\'expliquer.';

  @override
  String get authErrorInvalidCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get authErrorServerUnreachable =>
      'Impossible de joindre le serveur. Le backend est-il lancé ?';

  @override
  String get authErrorServerSlow =>
      'Le serveur met trop de temps à répondre. Réessayez.';

  @override
  String get authErrorSessionExpired =>
      'Votre session a expiré. Reconnectez-vous.';

  @override
  String get authErrorGoogleNoToken =>
      'Google n\'a pas renvoyé de jeton d\'identification. Réessayez.';

  @override
  String authErrorGoogleFailedCode(String code) {
    return 'La connexion avec Google a échoué ($code). Réessayez.';
  }

  @override
  String get authErrorGoogleFailed =>
      'La connexion avec Google a échoué. Veuillez réessayer.';

  @override
  String get authErrorInvalidEmail => 'Cette adresse e-mail n\'est pas valide.';

  @override
  String get authErrorUserDisabled => 'Ce compte a été désactivé.';

  @override
  String get authErrorEmailInUse =>
      'Un compte existe déjà avec cet e-mail. Connectez-vous plutôt.';

  @override
  String get authErrorWeakPassword =>
      'Le mot de passe est trop faible (au moins 6 caractères).';

  @override
  String get authErrorTooManyRequests =>
      'Trop de tentatives. Patientez un instant puis réessayez.';

  @override
  String get authErrorNoInternet => 'Pas de connexion Internet.';

  @override
  String get authErrorOtherSignInMethod =>
      'Cet e-mail est déjà utilisé avec une autre méthode de connexion.';

  @override
  String get authErrorMethodNotEnabled =>
      'Cette méthode de connexion n\'est pas activée dans Firebase.';

  @override
  String get authErrorFailed => 'L\'authentification a échoué. Réessayez.';

  @override
  String get authErrorSendEmail =>
      'Impossible d\'envoyer l\'e-mail. Réessayez.';

  @override
  String get authErrorNoAccountForEmail =>
      'Aucun compte n\'utilise cet e-mail.';

  @override
  String get authLoginTitle => 'Content de vous revoir';

  @override
  String get authLoginSubtitle =>
      'Connectez-vous pour poursuivre votre recherche de logement';

  @override
  String get authTrustedPlatform => 'PLATEFORME DE LOGEMENT DE CONFIANCE';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String get authForgotPassword => 'Mot de passe oublié ?';

  @override
  String get authLogIn => 'Se connecter';

  @override
  String get authNoAccount => 'Vous n\'avez pas de compte ?';

  @override
  String get authRegisterLink => 'S\'inscrire';

  @override
  String get authPrivacyProtected =>
      'Votre vie privée et votre identité protégées';

  @override
  String get authVerifyEmailFirst => 'Vérifiez d\'abord votre e-mail';

  @override
  String authResetLinkSent(String email) {
    return 'Si un compte existe pour $email, un lien de réinitialisation est en route.';
  }

  @override
  String get authCreateAccount => 'Créer un compte';

  @override
  String get authRegisterTagline => 'LA COLOCATION, SIMPLIFIÉE';

  @override
  String get authRegisterHeading => 'Rejoignez Colohouse';

  @override
  String get authRegisterSubtitle =>
      'Trouvez un logement et des colocataires qui vous correspondent';

  @override
  String get authPasswordHint => '8 caractères min., une lettre et un chiffre';

  @override
  String get authPasswordWeak => 'Faible';

  @override
  String get authPasswordFair => 'Moyen';

  @override
  String get authPasswordStrong => 'Fort';

  @override
  String get authConfirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get authConfirmPasswordHint => 'Saisissez à nouveau le mot de passe';

  @override
  String get authConfirmPasswordRequired =>
      'Veuillez confirmer votre mot de passe';

  @override
  String get authPasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get authVerifyInfoTitle => 'Vérifiez votre e-mail pour commencer';

  @override
  String get authVerifyInfoBody =>
      'Nous vous enverrons un lien pour confirmer votre adresse, puis vous pourrez trouver des colocataires et des annonces.';

  @override
  String get authHaveAccount => 'Vous avez déjà un compte ?';

  @override
  String get authTermsNotice =>
      'En vous inscrivant, vous acceptez les Conditions d\'utilisation et les Règles de la communauté de Colohouse.';

  @override
  String get authSplashSubtitle => 'Trouvez votre prochain chez-vous';

  @override
  String get authSplashTagline => 'LA COLOCATION SIMPLIFIÉE';

  @override
  String get authVerifyTitle => 'Consultez votre boîte de réception';

  @override
  String get authVerifySentTo => 'Nous avons envoyé un lien de vérification à';

  @override
  String get authVerifyYourEmail => 'votre adresse e-mail';

  @override
  String get authVerifyStep1 =>
      'Ouvrez l\'e-mail de Colohouse (vérifiez aussi vos spams).';

  @override
  String get authVerifyStep2 =>
      'Appuyez sur le lien de vérification qu\'il contient.';

  @override
  String authVerifyStep3(String button) {
    return 'Revenez ici et appuyez sur « $button ».';
  }

  @override
  String get authVerifiedButton => 'J\'ai vérifié mon e-mail';

  @override
  String get authUseAnotherAccount => 'Utiliser un autre compte';

  @override
  String get authResendEmail => 'Renvoyer l\'e-mail';

  @override
  String authResendEmailIn(int seconds) {
    return 'Renvoyer l\'e-mail dans $seconds s';
  }

  @override
  String get authEmailNotVerifiedYet =>
      'Votre e-mail n\'est pas encore vérifié. Cliquez sur le lien dans l\'e-mail.';

  @override
  String get authVerificationEmailResent =>
      'Un nouvel e-mail de vérification est en route.';

  @override
  String get authResetPasswordTitle => 'Réinitialiser votre mot de passe';

  @override
  String get authResetPasswordBody =>
      'Saisissez l\'e-mail de votre compte et nous vous enverrons un lien pour choisir un nouveau mot de passe.';

  @override
  String get authSendLink => 'Envoyer le lien';

  @override
  String get authContinueWithGoogle => 'Continuer avec Google';

  @override
  String get authConnecting => 'Connexion…';

  @override
  String get authOr => 'ou';

  @override
  String get homeGreetingMorning => 'Bonjour';

  @override
  String get homeGreetingAfternoon => 'Bon après-midi';

  @override
  String get homeGreetingEvening => 'Bonsoir';

  @override
  String homeGreetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get homeSubtitle => 'Voici ce qui se passe près de chez vous';

  @override
  String get homeRecentListings => 'Annonces récentes';

  @override
  String get homeListingsLoadError => 'Impossible de charger les annonces.';

  @override
  String get homeNoListingsTitle => 'Aucune annonce pour l\'instant';

  @override
  String get homeNoListingsSubtitle =>
      'Soyez le premier à publier une chambre !';

  @override
  String get homePotentialRoommates => 'Colocataires potentiels';

  @override
  String get homeSearchBarHint =>
      'Rechercher un logement, un quartier ou un colocataire…';

  @override
  String get homeActionBrowse => 'Parcourir';

  @override
  String get homeRoommates => 'Colocataires';

  @override
  String get homeActionPost => 'Publier';

  @override
  String get homeActionPreferences => 'Préférences';

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeVerificationMessage =>
      'Complétez votre profil pour être vérifié et débloquer toutes les fonctionnalités.';

  @override
  String get homeVerificationFix => 'Compléter';

  @override
  String get homeSearchHint => 'Rechercher des chambres, des quartiers...';

  @override
  String get homeTabRooms => 'Chambres et logements';

  @override
  String homePlacesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logements trouvés',
      one: '1 logement trouvé',
      zero: 'Aucun logement trouvé',
    );
    return '$_temp0';
  }

  @override
  String get homeSearching => 'Recherche en cours...';

  @override
  String get homeClearFilters => 'Effacer les filtres';

  @override
  String get homeFilters => 'Filtres';

  @override
  String get homeViewList => 'Liste';

  @override
  String get homeViewMap => 'Carte';

  @override
  String get homeNoMatchingListings =>
      'Aucune annonce ne correspond à ces filtres.';

  @override
  String get homeNoListingsFound => 'Aucune annonce trouvée.';

  @override
  String get homePostSelectCity => 'Veuillez choisir une ville';

  @override
  String get homePostPhotoRequired => 'Veuillez ajouter au moins une photo';

  @override
  String get homePostTitle => 'Publier une annonce';

  @override
  String get homePostPhotos => 'Photos';

  @override
  String get homePostPhotosHint =>
      'La première photo sera la photo de couverture';

  @override
  String get homePostCover => 'Couverture';

  @override
  String get homePostAddPhoto => 'Ajouter une photo';

  @override
  String get homePostDetails => 'Détails de l\'annonce';

  @override
  String get homePostTitleLabel => 'Titre';

  @override
  String get homePostTitleHint => 'ex. Chambre privée lumineuse';

  @override
  String get homePostDescription => 'Description';

  @override
  String get homePostRent => 'Loyer (TND)';

  @override
  String get homePostDeposit => 'Caution (TND)';

  @override
  String get homeRoomType => 'Type de chambre';

  @override
  String get homeRoomPrivateRoom => 'Chambre privée';

  @override
  String get homeRoomSharedRoom => 'Chambre partagée';

  @override
  String get homeRoomPrivate => 'Privée';

  @override
  String get homeRoomShared => 'Partagée';

  @override
  String get homeRoomStudio => 'Studio';

  @override
  String get homePostAvailableFrom => 'Disponible à partir du';

  @override
  String get homePostLocation => 'Emplacement';

  @override
  String get homeCity => 'Ville';

  @override
  String get homeCitiesLoadError => 'Impossible de charger les villes.';

  @override
  String get homePostAddress => 'Adresse exacte';

  @override
  String get homePostAddressHint => 'Rue, immeuble...';

  @override
  String get homePostPinpoint => 'Indiquez l\'emplacement exact :';

  @override
  String get homePostRules => 'Règles du logement';

  @override
  String get homePostRulesHint =>
      'ex. Non-fumeur, pas d\'animaux, calme après 22 h...';

  @override
  String get homePostPublish => 'Publier l\'annonce';

  @override
  String homeCardAvailable(String date) {
    return 'Disponible le $date';
  }

  @override
  String get homeCardVerifiedHost => 'Hôte vérifié';

  @override
  String get homeCardSharedBath => 'Salle de bain partagée';

  @override
  String get homePerMonth => '/ mois';

  @override
  String get homeCardUtilitiesIncluded => 'Charges comprises';

  @override
  String get homeCardExplore => 'Découvrir';

  @override
  String get homeFilterAny => 'Indifférent';

  @override
  String get homeFilterRentError =>
      'Le loyer min doit être inférieur au loyer max';

  @override
  String get homeFilterAnyCity => 'Toutes les villes';

  @override
  String get homeFilterMonthlyRent => 'Loyer mensuel (TND)';

  @override
  String get homeFilterMin => 'Min';

  @override
  String get homeFilterMax => 'Max';

  @override
  String get homeFilterNoLimit => 'Sans limite';

  @override
  String get homeFilterAvailableBy => 'Disponible au plus tard le';

  @override
  String get homeFilterAnyDate => 'N\'importe quelle date';

  @override
  String get homeFilterDistance => 'Distance';

  @override
  String get homeFilterChooseCity =>
      'Choisissez une ville pour chercher par distance';

  @override
  String get homeFilterAnyDistance => 'Toutes distances';

  @override
  String homeFilterWithinKm(int km) {
    return 'À moins de $km km du centre-ville';
  }

  @override
  String homeKm(String km) {
    return '$km km';
  }

  @override
  String get homeFilterSortBy => 'Trier par';

  @override
  String get homeSortNewest => 'Plus récentes d\'abord';

  @override
  String get homeSortPriceLow => 'Prix croissant';

  @override
  String get homeSortPriceHigh => 'Prix décroissant';

  @override
  String get homeSortDistance => 'Distance du centre-ville';

  @override
  String get homeFilterReset => 'Réinitialiser';

  @override
  String get homeFilterApply => 'Appliquer les filtres';

  @override
  String get homeMapAttribution => 'Contributeurs OpenStreetMap';

  @override
  String get homeMapNoResults =>
      'Aucune annonce ne correspond à votre recherche.';

  @override
  String homeMapMissingLocation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count annonces n\'ont pas d\'emplacement et n\'apparaissent que dans la liste.',
      one:
          '1 annonce n\'a pas d\'emplacement et n\'apparaît que dans la liste.',
    );
    return '$_temp0';
  }

  @override
  String homeMapPlacesAtSpot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logements à cet endroit',
      one: '1 logement à cet endroit',
    );
    return '$_temp0';
  }

  @override
  String get listingSendApplicationTitle => 'Envoyer une candidature';

  @override
  String listingSendApplicationMessage(String name) {
    return 'Envoyez un message à $name pour demander cette chambre.';
  }

  @override
  String get listingApplicationHint => 'Bonjour, je suis intéressé(e)...';

  @override
  String get listingApplyNow => 'Postuler';

  @override
  String get listingApplicationSent => 'Candidature envoyée avec succès !';

  @override
  String get listingDeleteTitle => 'Supprimer l\'annonce ?';

  @override
  String get listingDeleteMessage =>
      'L\'annonce sera masquée de la recherche. Cette action est irréversible.';

  @override
  String get listingDelete => 'Supprimer';

  @override
  String get listingDeleted => 'Annonce supprimée';

  @override
  String get listingEditPauseMenu => 'Modifier / Suspendre l\'annonce';

  @override
  String get listingDeleteMenu => 'Supprimer l\'annonce';

  @override
  String listingPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get listingVerifiedHost => 'HÔTE VÉRIFIÉ';

  @override
  String get listingPerMonth => '/ mois';

  @override
  String get listingPerMonthShort => '/ mois';

  @override
  String get listingUtilitiesIncluded => 'Charges comprises';

  @override
  String get listingRefundableDeposit => 'Caution remboursable';

  @override
  String listingAvailableFrom(String date) {
    return 'Disponible dès le $date';
  }

  @override
  String listingDistanceAway(String distance) {
    return 'À $distance km';
  }

  @override
  String get listingAboutPlace => 'À propos du logement';

  @override
  String get listingPhotoGallery => 'Galerie photos';

  @override
  String get listingHouseRules => 'Règles de la maison';

  @override
  String get listingNeighborhood => 'Quartier';

  @override
  String listingHostName(String name) {
    return 'Hôte : $name';
  }

  @override
  String get listingSending => 'Envoi...';

  @override
  String get listingApplyAgain => 'Postuler à nouveau';

  @override
  String get listingPreviousRequestDeclined =>
      'Votre demande précédente a été refusée par l\'hôte.';

  @override
  String get listingPreviousRequestCancelled =>
      'Vous avez annulé votre demande précédente.';

  @override
  String listingPreviousRequestStatus(String status) {
    return 'Statut de votre demande précédente : $status.';
  }

  @override
  String get listingRequestPending => 'Demande EN ATTENTE';

  @override
  String get listingRequestAccepted => 'Demande ACCEPTÉE';

  @override
  String get listingRequestDeclined => 'Demande REFUSÉE';

  @override
  String get listingRequestCancelled => 'Demande ANNULÉE';

  @override
  String listingRequestStatus(String status) {
    return 'Demande : $status';
  }

  @override
  String get listingRoomPrivate => 'Chambre privée';

  @override
  String get listingRoomShared => 'Chambre partagée';

  @override
  String get listingRoomStudio => 'Studio';

  @override
  String get listingDeletePhotoTitle => 'Supprimer la photo ?';

  @override
  String get listingDeletePhotoMessage =>
      'Voulez-vous vraiment retirer cette photo ?';

  @override
  String get listingPhotoDeleted => 'Photo supprimée';

  @override
  String get listingUpdated => 'Annonce mise à jour !';

  @override
  String get listingEditTitle => 'Modifier l\'annonce';

  @override
  String get listingCurrentPhotos => 'Photos actuelles';

  @override
  String get listingRemovePhotoHint => 'Touchez le X pour retirer une photo';

  @override
  String get listingCoverBadge => 'Couverture';

  @override
  String get listingActiveToggle => 'Annonce active';

  @override
  String get listingActiveToggleHint =>
      'Désactivez pour suspendre l\'annonce et la masquer de la recherche';

  @override
  String get listingTitleLabel => 'Titre de l\'annonce';

  @override
  String get listingDescriptionLabel => 'Description';

  @override
  String get listingRentLabel => 'Loyer (TND)';

  @override
  String get listingDepositLabel => 'Caution (TND)';

  @override
  String get listingAddressLabel => 'Adresse exacte';

  @override
  String get listingSaveChanges => 'Enregistrer les modifications';

  @override
  String get profileMyProfile => 'Mon profil';

  @override
  String get profileEditProfile => 'Modifier le profil';

  @override
  String get profileYourName => 'Votre nom';

  @override
  String get profilePersonalInfo => 'Infos personnelles';

  @override
  String get profilePhone => 'Téléphone';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBackground => 'Parcours';

  @override
  String get profileInstitution => 'Établissement';

  @override
  String get profileOccupation => 'Profession';

  @override
  String get profileCity => 'Ville';

  @override
  String get profileNotSet => 'Non renseigné';

  @override
  String profileErrorDetail(String error) {
    return 'Erreur : $error';
  }

  @override
  String get profileMyListings => 'Mes annonces';

  @override
  String get profileListingActive => 'Active';

  @override
  String get profileListingPaused => 'En pause';

  @override
  String get profileListingClosed => 'Fermée';

  @override
  String get profileSettingsPrivacy => 'Paramètres et confidentialité';

  @override
  String get profileFooterTagline => 'Colohouse — Trouvez votre logement';

  @override
  String get profileVerified => 'Compte vérifié';

  @override
  String get profileNotVerified => 'Non vérifié — complétez votre profil';

  @override
  String get profilePictureUpdated => 'Photo de profil mise à jour !';

  @override
  String get profileUpdated => 'Profil mis à jour';

  @override
  String profileUnexpectedError(String error) {
    return 'Erreur inattendue : $error';
  }

  @override
  String get profileAccountVerified => 'Votre compte est vérifié.';

  @override
  String get profileVerificationHint =>
      'Complétez entièrement votre profil. Un administrateur l\'examinera et vérifiera votre compte.';

  @override
  String get profileTapToChangePhoto => 'Touchez pour changer la photo';

  @override
  String get profilePhoneNumber => 'Numéro de téléphone';

  @override
  String get profileBioHint => 'Parlez de vous aux autres…';

  @override
  String get profileInstitutionLabel =>
      'Établissement / Organisation (facultatif)';

  @override
  String get profileInstitutionHint => 'Entreprise, école, ou laissez vide';

  @override
  String get profileOccupationLabel => 'Profession / Domaine (facultatif)';

  @override
  String get profileOccupationHint => 'ex. Ingénieur, Designer, Étudiant';

  @override
  String profileCitiesLoadError(String error) {
    return 'Impossible de charger les villes : $error';
  }

  @override
  String get profileCityOptional => 'Ville (facultatif)';

  @override
  String get profileCityNone => 'Aucune';

  @override
  String get profileSaveChanges => 'Enregistrer les modifications';

  @override
  String get profilePreferencesSaved => 'Préférences enregistrées';

  @override
  String get profileNoiseVeryQuiet => 'Très calme';

  @override
  String get profileNoiseLow => 'Peu de bruit';

  @override
  String get profileNoiseModerate => 'Modéré';

  @override
  String get profileNoiseLively => 'Animé';

  @override
  String get profileNoiseAny => 'Tout bruit OK';

  @override
  String get profileCleanChilled => 'Décontracté';

  @override
  String get profileCleanCasual => 'Détendu';

  @override
  String get profileCleanBalanced => 'Équilibré';

  @override
  String get profileCleanOrganized => 'Organisé';

  @override
  String get profileCleanImmaculate => 'Impeccable';

  @override
  String get profileSectionHousing => 'Logement';

  @override
  String get profileBudgetLabel => 'Budget (par mois)';

  @override
  String get profileRoomTypeLabel => 'Type de chambre préféré';

  @override
  String get profileNoPreference => 'Pas de préférence';

  @override
  String get profileRoomPrivate => 'Chambre privée';

  @override
  String get profileRoomShared => 'Chambre partagée';

  @override
  String get profileRoomStudio => 'Studio';

  @override
  String get profileMaxDistanceLabel => 'Distance max. du centre-ville (km)';

  @override
  String get profileSelectMoveInDate => 'Choisir la date d\'emménagement';

  @override
  String get profileClearDate => 'Effacer la date';

  @override
  String get profileSectionLifestyle => 'Mode de vie';

  @override
  String get profileSleepScheduleLabel => 'Rythme de sommeil';

  @override
  String get profileSleepEarly => 'Lève-tôt (réveil avant 7 h)';

  @override
  String get profileSleepNormal => 'Normal (7 h – 23 h)';

  @override
  String get profileSleepLate => 'Couche-tard (après minuit)';

  @override
  String get profileNoiseTolerance => 'Tolérance au bruit';

  @override
  String get profileNoiseMin => 'Calme';

  @override
  String get profileNoiseMax => 'Bruit OK';

  @override
  String get profileCleanliness => 'Propreté';

  @override
  String get profileCleanMin => 'Détendu';

  @override
  String get profileCleanMax => 'Très ordonné';

  @override
  String profileLabelValue(String label, int value) {
    return '$label : $value';
  }

  @override
  String get profileSectionPreferences => 'Préférences';

  @override
  String get profileSmoker => 'Je fume';

  @override
  String get profileSmokerSubtitle => 'Tabac et vapotage compris';

  @override
  String get profileAcceptsSmokers => 'D\'accord pour vivre avec un fumeur';

  @override
  String get profileAcceptsSmokersSubtitle =>
      'Ouvert aux colocataires qui fument';

  @override
  String get profileLookingForRoom => 'M\'afficher comme cherchant une chambre';

  @override
  String get profileLookingForRoomSubtitle =>
      'Visible par les autres personnes qui cherchent';

  @override
  String get profileSavePreferences => 'Enregistrer les préférences';

  @override
  String get profileDiscardChanges => 'Annuler les modifications';

  @override
  String get profileDeleteAccountTitle => 'Supprimer le compte ?';

  @override
  String get profileDeleteAccountMessage =>
      'Votre compte et toutes vos données seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get profileDelete => 'Supprimer';

  @override
  String get profileDeleteAccountError =>
      'Impossible de supprimer votre compte. Veuillez réessayer.';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profilePushEnabled => 'Activer les notifications push';

  @override
  String get profilePushEnabledSubtitle =>
      'Alertes pour les demandes et les messages';

  @override
  String get profileNotifyRequests => 'Suivi des demandes de logement';

  @override
  String get profileNotifyRequestsSubtitle =>
      'Acceptations, refus, nouvelles demandes';

  @override
  String get profileNotifyMessages => 'Nouveaux messages';

  @override
  String get profileNotifyMessagesSubtitle =>
      'Notifications des discussions privées';

  @override
  String get profilePrivacyTitle => 'La confidentialité d\'abord';

  @override
  String get profilePrivacyMessage =>
      'Vos coordonnées restent privées jusqu\'à ce que vous acceptiez une mise en relation.';

  @override
  String get profileDangerZone => 'Zone de danger';

  @override
  String get profileDeleteAccount => 'Supprimer le compte';

  @override
  String get profileDeleteAccountWarning =>
      'Supprimer votre compte effacera toutes vos données. Cette action est définitive.';

  @override
  String get profileDeleting => 'Suppression…';

  @override
  String get profileDeleteMyAccount => 'Supprimer mon compte';

  @override
  String get matchCompatibilityTitle => 'Compatibilité';

  @override
  String get matchUnavailableTitle => 'Ce profil n\'est pas disponible';

  @override
  String get matchUnavailableMessage =>
      'Seules les personnes qui cherchent une chambre, ou qui partagent une demande de logement avec vous, peuvent être consultées.';

  @override
  String get matchGoBack => 'Retour';

  @override
  String get matchMemberFallback => 'Membre ColoHouse';

  @override
  String get matchWhyThisScore => 'Pourquoi ce score';

  @override
  String get matchScoreBreakdown => 'Détail du score';

  @override
  String get matchBreakdownHint =>
      'Points par critère, 100 au total. Une préférence manquante compte pour moitié.';

  @override
  String matchAboutName(String name) {
    return 'À propos de $name';
  }

  @override
  String get matchAboutThem => 'À propos de cette personne';

  @override
  String get matchReasonSmoking =>
      'Vos habitudes de tabac ne correspondent pas';

  @override
  String get matchReasonBudget => 'Vos budgets diffèrent de plus de 30 %';

  @override
  String get matchReasonMoveInDate =>
      'Vos dates d\'emménagement sont espacées de plus de 60 jours';

  @override
  String get matchReasonNotLooking =>
      'Cette personne ne cherche pas de chambre pour le moment';

  @override
  String get matchReasonDefault =>
      'Certains de vos critères essentiels ne correspondent pas';

  @override
  String get matchNotCompatible => 'Colocataire non compatible';

  @override
  String get matchLoadError => 'Impossible de charger les colocataires';

  @override
  String get matchEmptyTitle => 'Aucun colocataire compatible pour l\'instant';

  @override
  String get matchEmptyMessage =>
      'Renseignez vos préférences de mode de vie et activez « Cherche une chambre » pour que les autres vous trouvent aussi.';

  @override
  String get matchSetPreferences => 'Définir mes préférences';

  @override
  String matchListHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colocataires compatibles · les meilleurs en premier',
      one: '1 colocataire compatible · les meilleurs en premier',
    );
    return '$_temp0';
  }

  @override
  String get matchPreferences => 'Préférences';

  @override
  String get matchNoMatchesYet => 'Pas encore de colocataires compatibles';

  @override
  String get matchNoMatchesSubtitle =>
      'Renseignez vos préférences de mode de vie pour rencontrer des colocataires compatibles.';

  @override
  String get matchSetUp => 'Configurer';

  @override
  String get matchGreat => 'Excellente compatibilité';

  @override
  String get matchGood => 'Bonne compatibilité';

  @override
  String get matchLow => 'Faible compatibilité';

  @override
  String matchScoreSemantics(int score) {
    return 'Compatibilité $score sur 100';
  }

  @override
  String get matchCaption => 'compatible';

  @override
  String get matchCriterionBudget => 'Budget';

  @override
  String get matchCriterionSleepSchedule => 'Rythme de sommeil';

  @override
  String get matchCriterionCleanliness => 'Propreté';

  @override
  String get matchCriterionNoiseTolerance => 'Tolérance au bruit';

  @override
  String get matchCriterionSmoking => 'Tabac';

  @override
  String get matchCriterionDistance => 'Distance';

  @override
  String matchPoints(String points, int max) {
    return '$points / $max pts';
  }

  @override
  String get matchNotFilledYet => 'Pas encore renseigné (compte pour moitié)';

  @override
  String get matchDistanceUnknown => 'Distance : inconnue';

  @override
  String get matchSameCity => 'Même ville';

  @override
  String matchDistanceBetweenCities(String km) {
    return 'Distance entre vos villes : $km km';
  }

  @override
  String matchYouThem(String you, String them) {
    return 'Vous : $you · L\'autre : $them';
  }

  @override
  String get matchNotSet => 'Non renseigné';

  @override
  String matchBudgetPerMonth(String amount) {
    return '$amount / mois';
  }

  @override
  String get matchSleepEarly => 'Lève-tôt';

  @override
  String get matchSleepNormal => 'Normal';

  @override
  String get matchSleepLate => 'Couche-tard';

  @override
  String get matchSmoker => 'Fumeur';

  @override
  String get matchNonSmoker => 'Non-fumeur';

  @override
  String get chatTitle => 'Discussion';

  @override
  String get chatTabMessages => 'Messages';

  @override
  String get chatTabRequests => 'Demandes';

  @override
  String get chatTabSent => 'Envoyées';

  @override
  String get chatMember => 'Membre ColoHouse';

  @override
  String get chatToday => 'Aujourd\'hui';

  @override
  String get chatYesterday => 'Hier';

  @override
  String get chatTimeNow => 'maintenant';

  @override
  String chatTimeMinutes(int count) {
    return '$count min';
  }

  @override
  String chatTimeHours(int count) {
    return '$count h';
  }

  @override
  String get chatStatusPending => 'En attente';

  @override
  String get chatStatusAccepted => 'Acceptée';

  @override
  String get chatStatusDeclined => 'Refusée';

  @override
  String get chatStatusCancelled => 'Annulée';

  @override
  String get chatStatusCompleted => 'Terminée';

  @override
  String get chatMessageCopied => 'Message copié';

  @override
  String get chatSending => 'Envoi en cours';

  @override
  String get chatRead => 'Lu';

  @override
  String get chatComposerHint => 'Écrire un message...';

  @override
  String get chatSend => 'Envoyer';

  @override
  String get chatOpenError =>
      'Impossible d\'ouvrir cette discussion. Réessayez.';

  @override
  String get chatUnavailable => 'Cette discussion n\'est plus disponible';

  @override
  String get chatBackToChats => 'Retour à mes discussions';

  @override
  String get chatLoginAgainTitle => 'Reconnectez-vous pour discuter';

  @override
  String get chatLoginAgainMessage =>
      'La messagerie nécessite une connexion avec votre e-mail ou votre compte Google. Déconnectez-vous, puis reconnectez-vous avec votre e-mail ou Google.';

  @override
  String get chatLogOut => 'Se déconnecter';

  @override
  String get chatNoAccess =>
      'Vous n\'avez pas accès à cette discussion. Déconnectez-vous et reconnectez-vous, puis réessayez.';

  @override
  String get chatMessagesLoadError =>
      'Impossible de charger les messages. Vérifiez votre connexion et réessayez.';

  @override
  String chatMessageTooLong(int max) {
    return 'Votre message est trop long ($max caractères max.).';
  }

  @override
  String get chatSendDenied =>
      'Vous ne pouvez pas envoyer de messages dans cette discussion. Déconnectez-vous et reconnectez-vous.';

  @override
  String get chatSendFailed =>
      'Message non envoyé. Vérifiez votre connexion et réessayez.';

  @override
  String get chatSayHello => 'Dites bonjour 👋';

  @override
  String chatStartConversation(String title) {
    return 'Lancez la discussion à propos de « $title ».';
  }

  @override
  String chatStartConversationWith(String name, String title) {
    return 'Lancez la discussion avec $name à propos de « $title ».';
  }

  @override
  String get chatListLoadError => 'Impossible de charger vos discussions.';

  @override
  String get chatNoConversations => 'Aucune discussion pour l\'instant';

  @override
  String get chatNoConversationsMessage =>
      'Quand un propriétaire accepte une demande, votre discussion s\'ouvre ici.';

  @override
  String chatYouPrefix(String message) {
    return 'Vous : $message';
  }

  @override
  String get chatRequestsLoadError => 'Impossible de charger vos demandes.';

  @override
  String get chatRequestsEmptyTitle => 'Aucune demande pour l\'instant';

  @override
  String get chatRequestsEmptyMessage =>
      'Quand quelqu\'un demande l\'une de vos chambres, la demande apparaît ici.';

  @override
  String get chatIncomingRequest => 'DEMANDE REÇUE';

  @override
  String get chatActionRequired => 'Action requise';

  @override
  String chatRequestFor(String title) {
    return 'Demande pour $title';
  }

  @override
  String chatRequestFrom(String name) {
    return 'De : $name';
  }

  @override
  String get chatReviewRequest => 'Voir la demande';

  @override
  String get chatReceivedRequests => 'DEMANDES REÇUES';

  @override
  String chatWants(String title) {
    return 'Souhaite : $title';
  }

  @override
  String get chatDecline => 'Refuser';

  @override
  String get chatAccept => 'Accepter';

  @override
  String get chatContactUnlocked => 'Coordonnées débloquées';

  @override
  String chatPhone(String phone) {
    return 'Téléphone : $phone';
  }

  @override
  String chatAddress(String address) {
    return 'Adresse : $address';
  }

  @override
  String get chatNotAvailable => 'N/D';

  @override
  String get chatCompatibility => 'Compatibilité';

  @override
  String get chatOpenChat => 'Ouvrir la discussion';

  @override
  String chatRequestFromTitle(String name) {
    return 'Demande de $name';
  }

  @override
  String get chatNoMessage => 'Aucun message.';

  @override
  String chatRequestAccepted(String name) {
    return 'Demande acceptée. Vous pouvez maintenant discuter avec $name.';
  }

  @override
  String get chatRequestDeclined => 'Demande refusée.';

  @override
  String get chatAcceptSuccess => 'Demande acceptée.';

  @override
  String chatErrorDetails(String error) {
    return 'Erreur : $error';
  }

  @override
  String get chatCancelRequestTitle => 'Annuler la demande ?';

  @override
  String get chatCancelRequestMessage =>
      'Voulez-vous vraiment retirer cette demande ?';

  @override
  String get chatNo => 'Non';

  @override
  String get chatYesCancel => 'Oui, annuler';

  @override
  String get chatRequestCancelled => 'Demande annulée';

  @override
  String get chatSentLoadError =>
      'Impossible de charger vos demandes envoyées.';

  @override
  String get chatSentEmptyTitle => 'Aucune demande envoyée';

  @override
  String get chatSentEmptyMessage =>
      'Quand vous demandez une chambre, la demande apparaît ici.';

  @override
  String chatRequestTo(String name) {
    return 'À : $name';
  }

  @override
  String get chatRequestAcceptedBadge => 'Demande acceptée !';

  @override
  String get chatCancelRequest => 'Annuler la demande';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifMarkAllRead => 'Tout marquer comme lu';

  @override
  String get notifAllMarkedRead =>
      'Toutes les notifications sont marquées comme lues';

  @override
  String get notifToday => 'Aujourd\'hui';

  @override
  String get notifEarlier => 'Plus tôt';

  @override
  String get notifEmptyTitle => 'Aucune notification pour l\'instant';

  @override
  String get notifEmptyMessage =>
      'Les nouvelles demandes de logement, les réponses à vos demandes et les nouveaux messages apparaîtront ici.';

  @override
  String get notifLoadError => 'Impossible de charger vos notifications';

  @override
  String get notifJustNow => 'à l\'instant';

  @override
  String notifMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
      one: 'il y a 1 min',
    );
    return '$_temp0';
  }

  @override
  String notifHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count h',
      one: 'il y a 1 h',
    );
    return '$_temp0';
  }

  @override
  String get notifYesterday => 'hier';

  @override
  String notifBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications ($count non lues)',
      one: 'Notifications (1 non lue)',
    );
    return '$_temp0';
  }

  @override
  String get listingAddPhotos => 'Ajouter des photos';

  @override
  String get listingPhotosAdded => 'Photos ajoutées';

  @override
  String get aiDraftButton => 'Rédiger mon annonce avec l\'IA';

  @override
  String get aiDraftAgain => 'Rédiger à nouveau';

  @override
  String get aiDraftSubtitle =>
      'Gemini regarde vos photos et remplit le formulaire pour vous. Vous vérifiez avant de publier.';

  @override
  String get aiDraftLoading => 'Gemini regarde vos photos…';

  @override
  String get aiDraftDone =>
      'Rempli par l\'IA à partir de vos photos. Vérifiez tout avant de publier.';

  @override
  String aiDraftRent(int rent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annonces similaires',
      one: '1 annonce similaire',
    );
    return 'Loyer suggéré : $rent TND, d\'après $_temp0.';
  }

  @override
  String aiDraftIncluded(String items) {
    return 'Inclus : $items';
  }

  @override
  String get aiDraftNotRoom =>
      'Ces photos ne montrent pas l\'intérieur d\'une chambre. Ajoutez des photos de la chambre.';

  @override
  String get aiDraftUnavailable =>
      'L\'IA n\'est pas disponible pour le moment. Remplissez le formulaire vous-même.';
}
