// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ColoHouse';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navPost => 'Post';

  @override
  String get navChat => 'Chat';

  @override
  String get navProfile => 'Profile';

  @override
  String get drawerOpenMenu => 'Open menu';

  @override
  String get drawerHome => 'Home';

  @override
  String get drawerSearch => 'Search housing';

  @override
  String get drawerPostListing => 'Post a listing';

  @override
  String get drawerMessages => 'Messages';

  @override
  String get drawerRoommates => 'Compatible roommates';

  @override
  String get drawerNotifications => 'Notifications';

  @override
  String get drawerPreferences => 'Roommate preferences';

  @override
  String get drawerSettings => 'Settings';

  @override
  String get drawerDarkMode => 'Dark mode';

  @override
  String get drawerLanguage => 'Language';

  @override
  String get drawerLogout => 'Log out';

  @override
  String get languageTitle => 'Choose a language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get themeSwitchToLight => 'Switch to light mode';

  @override
  String get themeSwitchToDark => 'Switch to dark mode';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonError => 'Something went wrong. Try again.';

  @override
  String get drawerProfile => 'My profile';

  @override
  String get adLabel => 'Advertisement';

  @override
  String get postSuccessTitle => 'Listing published!';

  @override
  String get postSuccessMessage => 'Students can now find your place.';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLanguageSubtitle =>
      'Language of the app and of the notifications';

  @override
  String get validationRequired => 'Required';

  @override
  String validationFieldRequired(String field) {
    return '$field is required';
  }

  @override
  String validationFieldTooLong(String field) {
    return '$field is too long';
  }

  @override
  String get validationEmailRequired => 'Email is required';

  @override
  String get validationEmailInvalid =>
      'Enter a valid email address (e.g. you@example.com)';

  @override
  String get validationPasswordRequired => 'Password is required';

  @override
  String get validationPasswordLength => 'Use at least 8 characters';

  @override
  String get validationPasswordLetter => 'Add at least one letter';

  @override
  String get validationPasswordDigit => 'Add at least one digit';

  @override
  String validationMinChars(int min) {
    return 'Use at least $min characters';
  }

  @override
  String validationMaxChars(int max) {
    return 'Use at most $max characters';
  }

  @override
  String get validationWholeNumber => 'Enter a whole number';

  @override
  String validationMinValue(int min) {
    return 'Must be at least $min';
  }

  @override
  String validationMaxValue(int max) {
    return 'Must be at most $max';
  }

  @override
  String get validationDecimal => 'Enter a number, e.g. 3.5';

  @override
  String get validationMoreThanZero => 'Must be more than 0';

  @override
  String validationMaxKm(int max) {
    return 'Must be at most $max km';
  }

  @override
  String get authFirstName => 'First name';

  @override
  String get authLastName => 'Last name';

  @override
  String get aiSearchTooltip => 'Search with AI';

  @override
  String get aiSearchTitle => 'Search with AI';

  @override
  String get aiSearchSubtitle =>
      'Describe the place you want in your own words, in any language.';

  @override
  String get aiSearchHint =>
      'e.g. a private room in Tunis under 400 TND for January';

  @override
  String get aiSearchExample1 => 'Private room in Tunis under 400 TND';

  @override
  String get aiSearchExample2 => 'Cheapest studio in Sousse';

  @override
  String get aiSearchExample3 => 'Shared room available in January';

  @override
  String get aiSearchButton => 'Find listings';

  @override
  String get aiSearchLoading => 'Understanding your search…';

  @override
  String get aiSearchApplied =>
      'Filters set by AI. You can adjust them anytime.';

  @override
  String get aiSearchFallbackNotice =>
      'AI is unavailable right now, a simple search was used.';

  @override
  String get aiExplainButton => 'Explain this match with AI';

  @override
  String get aiExplainLoading => 'Writing the explanation…';

  @override
  String get aiExplainTitle => 'AI explanation';

  @override
  String get aiExplainFallbackTitle => 'Summary';

  @override
  String get aiExplainDisclaimer =>
      'The score is computed by ColoHouse. The AI only puts it into words.';

  @override
  String get authErrorInvalidCredentials => 'Invalid email or password.';

  @override
  String get authErrorServerUnreachable =>
      'Cannot reach the server. Is the backend running?';

  @override
  String get authErrorServerSlow =>
      'The server is taking too long to answer. Try again.';

  @override
  String get authErrorSessionExpired => 'Your session expired. Log in again.';

  @override
  String get authErrorGoogleNoToken =>
      'Google did not return an ID token. Try again.';

  @override
  String authErrorGoogleFailedCode(String code) {
    return 'Google sign-in failed ($code). Try again.';
  }

  @override
  String get authErrorGoogleFailed =>
      'Google sign-in failed. Please try again.';

  @override
  String get authErrorInvalidEmail => 'This email address is not valid.';

  @override
  String get authErrorUserDisabled => 'This account has been disabled.';

  @override
  String get authErrorEmailInUse =>
      'An account already exists with this email. Log in instead.';

  @override
  String get authErrorWeakPassword =>
      'The password is too weak (at least 6 characters).';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Wait a moment and try again.';

  @override
  String get authErrorNoInternet => 'No internet connection.';

  @override
  String get authErrorOtherSignInMethod =>
      'This email is already used with another sign-in method.';

  @override
  String get authErrorMethodNotEnabled =>
      'This sign-in method is not enabled in Firebase.';

  @override
  String get authErrorFailed => 'Authentication failed. Try again.';

  @override
  String get authErrorSendEmail => 'Could not send the email. Try again.';

  @override
  String get authErrorNoAccountForEmail => 'No account uses this email.';

  @override
  String get authLoginTitle => 'Welcome back';

  @override
  String get authLoginSubtitle => 'Log in to continue your housing search';

  @override
  String get authTrustedPlatform => 'TRUSTED HOUSING PLATFORM';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authLogIn => 'Log in';

  @override
  String get authNoAccount => 'Don\'t have an account?';

  @override
  String get authRegisterLink => 'Register';

  @override
  String get authPrivacyProtected => 'Your Privacy & Identity Protected';

  @override
  String get authVerifyEmailFirst => 'Verify your email first';

  @override
  String authResetLinkSent(String email) {
    return 'If an account exists for $email, a reset link is on its way.';
  }

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authRegisterTagline => 'SHARED LIVING, SIMPLIFIED';

  @override
  String get authRegisterHeading => 'Join Colohouse';

  @override
  String get authRegisterSubtitle => 'Find housing and roommates that fit you';

  @override
  String get authPasswordHint => '8+ characters, a letter and a digit';

  @override
  String get authPasswordWeak => 'Weak';

  @override
  String get authPasswordFair => 'Fair';

  @override
  String get authPasswordStrong => 'Strong';

  @override
  String get authConfirmPasswordLabel => 'Confirm password';

  @override
  String get authConfirmPasswordHint => 'Re-enter password';

  @override
  String get authConfirmPasswordRequired => 'Please confirm your password';

  @override
  String get authPasswordsDoNotMatch => 'Passwords do not match';

  @override
  String get authVerifyInfoTitle => 'Verify your email to get started';

  @override
  String get authVerifyInfoBody =>
      'We\'ll send you a link to confirm your address, then you can find roommates and listings.';

  @override
  String get authHaveAccount => 'Already have an account?';

  @override
  String get authTermsNotice =>
      'By registering, you agree to Colohouse Terms of Service and Community Guidelines.';

  @override
  String get authSplashSubtitle => 'Find your next home';

  @override
  String get authSplashTagline => 'SHARED LIVING SIMPLIFIED';

  @override
  String get authVerifyTitle => 'Check your inbox';

  @override
  String get authVerifySentTo => 'We sent a verification link to';

  @override
  String get authVerifyYourEmail => 'your email address';

  @override
  String get authVerifyStep1 =>
      'Open the email from Colohouse (check your spam folder too).';

  @override
  String get authVerifyStep2 => 'Tap the verification link inside.';

  @override
  String authVerifyStep3(String button) {
    return 'Come back here and tap \"$button\".';
  }

  @override
  String get authVerifiedButton => 'I\'ve verified my email';

  @override
  String get authUseAnotherAccount => 'Use another account';

  @override
  String get authResendEmail => 'Resend email';

  @override
  String authResendEmailIn(int seconds) {
    return 'Resend email in ${seconds}s';
  }

  @override
  String get authEmailNotVerifiedYet =>
      'Your email is not verified yet. Click the link in the email.';

  @override
  String get authVerificationEmailResent =>
      'A new verification email is on its way.';

  @override
  String get authResetPasswordTitle => 'Reset your password';

  @override
  String get authResetPasswordBody =>
      'Enter your account email and we\'ll send you a link to choose a new password.';

  @override
  String get authSendLink => 'Send link';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authConnecting => 'Connecting…';

  @override
  String get authOr => 'or';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String homeGreetingWithName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get homeSubtitle => 'Here\'s what\'s happening near you';

  @override
  String get homeRecentListings => 'Recent Listings';

  @override
  String get homeListingsLoadError => 'Could not load listings.';

  @override
  String get homeNoListingsTitle => 'No listings yet';

  @override
  String get homeNoListingsSubtitle => 'Be the first to post a room!';

  @override
  String get homePotentialRoommates => 'Potential roommates';

  @override
  String get homeSearchBarHint => 'Search housing, areas, or roommates…';

  @override
  String get homeActionBrowse => 'Browse';

  @override
  String get homeRoommates => 'Roommates';

  @override
  String get homeActionPost => 'Post';

  @override
  String get homeActionPreferences => 'Preferences';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeVerificationMessage =>
      'Complete your profile to get verified and unlock all features.';

  @override
  String get homeVerificationFix => 'Fix';

  @override
  String get homeSearchHint => 'Search rooms, areas...';

  @override
  String get homeTabRooms => 'Rooms & Homes';

  @override
  String homePlacesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places found',
      one: '1 place found',
      zero: 'No places found',
    );
    return '$_temp0';
  }

  @override
  String get homeSearching => 'Searching...';

  @override
  String get homeClearFilters => 'Clear filters';

  @override
  String get homeFilters => 'Filters';

  @override
  String get homeViewList => 'List';

  @override
  String get homeViewMap => 'Map';

  @override
  String get homeNoMatchingListings => 'No listings match these filters.';

  @override
  String get homeNoListingsFound => 'No listings found.';

  @override
  String get homePostSelectCity => 'Please select a city';

  @override
  String get homePostPhotoRequired => 'Please add at least one photo';

  @override
  String get homePostTitle => 'Post a Listing';

  @override
  String get homePostPhotos => 'Photos';

  @override
  String get homePostPhotosHint => 'First photo will be the cover';

  @override
  String get homePostCover => 'Cover';

  @override
  String get homePostAddPhoto => 'Add Photo';

  @override
  String get homePostDetails => 'Listing Details';

  @override
  String get homePostTitleLabel => 'Title';

  @override
  String get homePostTitleHint => 'e.g. Sunny private room';

  @override
  String get homePostDescription => 'Description';

  @override
  String get homePostRent => 'Rent (TND)';

  @override
  String get homePostDeposit => 'Deposit (TND)';

  @override
  String get homeRoomType => 'Room type';

  @override
  String get homeRoomPrivateRoom => 'Private room';

  @override
  String get homeRoomSharedRoom => 'Shared room';

  @override
  String get homeRoomPrivate => 'Private';

  @override
  String get homeRoomShared => 'Shared';

  @override
  String get homeRoomStudio => 'Studio';

  @override
  String get homePostAvailableFrom => 'Available from';

  @override
  String get homePostLocation => 'Location';

  @override
  String get homeCity => 'City';

  @override
  String get homeCitiesLoadError => 'Could not load cities.';

  @override
  String get homePostAddress => 'Exact Address';

  @override
  String get homePostAddressHint => 'Street name, building...';

  @override
  String get homePostPinpoint => 'Pinpoint the exact location:';

  @override
  String get homePostRules => 'House Rules';

  @override
  String get homePostRulesHint =>
      'e.g. No smoking, no pets, quiet after 10 PM...';

  @override
  String get homePostPublish => 'Publish Listing';

  @override
  String homeCardAvailable(String date) {
    return 'Available $date';
  }

  @override
  String get homeCardVerifiedHost => 'Verified Host';

  @override
  String get homeCardSharedBath => 'Shared Bath';

  @override
  String get homePerMonth => '/ month';

  @override
  String get homeCardUtilitiesIncluded => 'All utilities included';

  @override
  String get homeCardExplore => 'Explore';

  @override
  String get homeFilterAny => 'Any';

  @override
  String get homeFilterRentError => 'Min rent must be lower than max rent';

  @override
  String get homeFilterAnyCity => 'Any city';

  @override
  String get homeFilterMonthlyRent => 'Monthly rent (TND)';

  @override
  String get homeFilterMin => 'Min';

  @override
  String get homeFilterMax => 'Max';

  @override
  String get homeFilterNoLimit => 'No limit';

  @override
  String get homeFilterAvailableBy => 'Available by';

  @override
  String get homeFilterAnyDate => 'Any date';

  @override
  String get homeFilterDistance => 'Distance';

  @override
  String get homeFilterChooseCity => 'Choose a city to search by distance';

  @override
  String get homeFilterAnyDistance => 'Any distance';

  @override
  String homeFilterWithinKm(int km) {
    return 'Within $km km of the city center';
  }

  @override
  String homeKm(String km) {
    return '$km km';
  }

  @override
  String get homeFilterSortBy => 'Sort by';

  @override
  String get homeSortNewest => 'Newest first';

  @override
  String get homeSortPriceLow => 'Price: low to high';

  @override
  String get homeSortPriceHigh => 'Price: high to low';

  @override
  String get homeSortDistance => 'Distance from city center';

  @override
  String get homeFilterReset => 'Reset';

  @override
  String get homeFilterApply => 'Apply filters';

  @override
  String get homeMapAttribution => 'OpenStreetMap contributors';

  @override
  String get homeMapNoResults => 'No listings match your search.';

  @override
  String homeMapMissingLocation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings have no location and are only in the list.',
      one: '1 listing has no location and is only in the list.',
    );
    return '$_temp0';
  }

  @override
  String homeMapPlacesAtSpot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places at this spot',
      one: '1 place at this spot',
    );
    return '$_temp0';
  }

  @override
  String get listingSendApplicationTitle => 'Send Application';

  @override
  String listingSendApplicationMessage(String name) {
    return 'Send a message to $name to ask for this room.';
  }

  @override
  String get listingApplicationHint => 'Hi, I am interested...';

  @override
  String get listingApplyNow => 'Apply Now';

  @override
  String get listingApplicationSent => 'Application sent successfully!';

  @override
  String get listingDeleteTitle => 'Delete Listing?';

  @override
  String get listingDeleteMessage =>
      'This will hide the listing from the search. You cannot undo this.';

  @override
  String get listingDelete => 'Delete';

  @override
  String get listingDeleted => 'Listing deleted';

  @override
  String get listingEditPauseMenu => 'Edit / Pause Listing';

  @override
  String get listingDeleteMenu => 'Delete Listing';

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
  String get listingVerifiedHost => 'VERIFIED HOST';

  @override
  String get listingPerMonth => '/ month';

  @override
  String get listingPerMonthShort => '/ mo';

  @override
  String get listingUtilitiesIncluded => 'Utilities included';

  @override
  String get listingRefundableDeposit => 'Refundable Deposit';

  @override
  String listingAvailableFrom(String date) {
    return 'Available $date';
  }

  @override
  String listingDistanceAway(String distance) {
    return '$distance km away';
  }

  @override
  String get listingAboutPlace => 'About this place';

  @override
  String get listingPhotoGallery => 'Photo Gallery';

  @override
  String get listingHouseRules => 'House Rules';

  @override
  String get listingNeighborhood => 'Neighborhood';

  @override
  String listingHostName(String name) {
    return 'Host: $name';
  }

  @override
  String get listingSending => 'Sending...';

  @override
  String get listingApplyAgain => 'Apply Again';

  @override
  String get listingPreviousRequestDeclined =>
      'Your previous request was declined by the host.';

  @override
  String get listingPreviousRequestCancelled =>
      'You cancelled your previous request.';

  @override
  String listingPreviousRequestStatus(String status) {
    return 'Your previous request was $status.';
  }

  @override
  String get listingRequestPending => 'Request PENDING';

  @override
  String get listingRequestAccepted => 'Request ACCEPTED';

  @override
  String get listingRequestDeclined => 'Request DECLINED';

  @override
  String get listingRequestCancelled => 'Request CANCELLED';

  @override
  String listingRequestStatus(String status) {
    return 'Request $status';
  }

  @override
  String get listingRoomPrivate => 'Private room';

  @override
  String get listingRoomShared => 'Shared room';

  @override
  String get listingRoomStudio => 'Studio';

  @override
  String get listingDeletePhotoTitle => 'Delete Photo?';

  @override
  String get listingDeletePhotoMessage =>
      'Are you sure you want to remove this photo?';

  @override
  String get listingPhotoDeleted => 'Photo deleted';

  @override
  String get listingUpdated => 'Listing updated!';

  @override
  String get listingEditTitle => 'Edit Listing';

  @override
  String get listingCurrentPhotos => 'Current Photos';

  @override
  String get listingRemovePhotoHint => 'Tap the X to remove a photo';

  @override
  String get listingCoverBadge => 'Cover';

  @override
  String get listingActiveToggle => 'Listing is Active';

  @override
  String get listingActiveToggleHint =>
      'Turn off to pause and hide from search';

  @override
  String get listingTitleLabel => 'Listing Title';

  @override
  String get listingDescriptionLabel => 'Description';

  @override
  String get listingRentLabel => 'Rent (TND)';

  @override
  String get listingDepositLabel => 'Deposit (TND)';

  @override
  String get listingAddressLabel => 'Exact Address';

  @override
  String get listingSaveChanges => 'Save Changes';

  @override
  String get profileMyProfile => 'My profile';

  @override
  String get profileEditProfile => 'Edit profile';

  @override
  String get profileYourName => 'Your name';

  @override
  String get profilePersonalInfo => 'Personal info';

  @override
  String get profilePhone => 'Phone';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileBackground => 'Background';

  @override
  String get profileInstitution => 'Institution';

  @override
  String get profileOccupation => 'Occupation';

  @override
  String get profileCity => 'City';

  @override
  String get profileNotSet => 'Not set';

  @override
  String profileErrorDetail(String error) {
    return 'Error: $error';
  }

  @override
  String get profileMyListings => 'My listings';

  @override
  String get profileListingActive => 'Active';

  @override
  String get profileListingPaused => 'Paused';

  @override
  String get profileListingClosed => 'Closed';

  @override
  String get profileSettingsPrivacy => 'Settings & privacy';

  @override
  String get profileFooterTagline => 'Colohouse — Find your home';

  @override
  String get profileVerified => 'Verified account';

  @override
  String get profileNotVerified => 'Not verified — complete your profile';

  @override
  String get profilePictureUpdated => 'Profile picture updated!';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String profileUnexpectedError(String error) {
    return 'Unexpected error: $error';
  }

  @override
  String get profileAccountVerified => 'Your account is verified.';

  @override
  String get profileVerificationHint =>
      'Fill in your profile completely. An admin will review and verify your account.';

  @override
  String get profileTapToChangePhoto => 'Tap to change photo';

  @override
  String get profilePhoneNumber => 'Phone number';

  @override
  String get profileBioHint => 'Tell others about yourself…';

  @override
  String get profileInstitutionLabel => 'Institution / Organization (optional)';

  @override
  String get profileInstitutionHint => 'Company, school, or leave blank';

  @override
  String get profileOccupationLabel => 'Occupation / Field (optional)';

  @override
  String get profileOccupationHint => 'e.g. Engineer, Designer, Student';

  @override
  String profileCitiesLoadError(String error) {
    return 'Failed to load cities: $error';
  }

  @override
  String get profileCityOptional => 'City (optional)';

  @override
  String get profileCityNone => 'None';

  @override
  String get profileSaveChanges => 'Save changes';

  @override
  String get profilePreferencesSaved => 'Preferences saved';

  @override
  String get profileNoiseVeryQuiet => 'Very quiet';

  @override
  String get profileNoiseLow => 'Low noise';

  @override
  String get profileNoiseModerate => 'Moderate';

  @override
  String get profileNoiseLively => 'Lively';

  @override
  String get profileNoiseAny => 'Any sound OK';

  @override
  String get profileCleanChilled => 'Chilled';

  @override
  String get profileCleanCasual => 'Casual';

  @override
  String get profileCleanBalanced => 'Balanced';

  @override
  String get profileCleanOrganized => 'Organized';

  @override
  String get profileCleanImmaculate => 'Immaculate';

  @override
  String get profileSectionHousing => 'Housing';

  @override
  String get profileBudgetLabel => 'Budget (per month)';

  @override
  String get profileRoomTypeLabel => 'Preferred room type';

  @override
  String get profileNoPreference => 'No preference';

  @override
  String get profileRoomPrivate => 'Private room';

  @override
  String get profileRoomShared => 'Shared room';

  @override
  String get profileRoomStudio => 'Studio';

  @override
  String get profileMaxDistanceLabel => 'Max distance to city center (km)';

  @override
  String get profileSelectMoveInDate => 'Select move-in date';

  @override
  String get profileClearDate => 'Clear date';

  @override
  String get profileSectionLifestyle => 'Lifestyle';

  @override
  String get profileSleepScheduleLabel => 'Sleep schedule';

  @override
  String get profileSleepEarly => 'Early bird (wake before 7 AM)';

  @override
  String get profileSleepNormal => 'Normal (7 AM – 11 PM)';

  @override
  String get profileSleepLate => 'Night owl (past midnight)';

  @override
  String get profileNoiseTolerance => 'Noise tolerance';

  @override
  String get profileNoiseMin => 'Quiet';

  @override
  String get profileNoiseMax => 'Loud OK';

  @override
  String get profileCleanliness => 'Cleanliness';

  @override
  String get profileCleanMin => 'Relaxed';

  @override
  String get profileCleanMax => 'Very tidy';

  @override
  String profileLabelValue(String label, int value) {
    return '$label: $value';
  }

  @override
  String get profileSectionPreferences => 'Preferences';

  @override
  String get profileSmoker => 'I smoke';

  @override
  String get profileSmokerSubtitle => 'Includes tobacco and vaping';

  @override
  String get profileAcceptsSmokers => 'OK to live with a smoker';

  @override
  String get profileAcceptsSmokersSubtitle => 'Open to flatmates who smoke';

  @override
  String get profileLookingForRoom => 'Show me as looking for a room';

  @override
  String get profileLookingForRoomSubtitle =>
      'Visible to other people searching';

  @override
  String get profileSavePreferences => 'Save preferences';

  @override
  String get profileDiscardChanges => 'Discard changes';

  @override
  String get profileDeleteAccountTitle => 'Delete account?';

  @override
  String get profileDeleteAccountMessage =>
      'This permanently deletes your account and all your data. This cannot be undone.';

  @override
  String get profileDelete => 'Delete';

  @override
  String get profileDeleteAccountError =>
      'Could not delete your account. Please try again.';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profilePushEnabled => 'Enable push notifications';

  @override
  String get profilePushEnabledSubtitle => 'Alerts for requests and messages';

  @override
  String get profileNotifyRequests => 'Housing request updates';

  @override
  String get profileNotifyRequestsSubtitle =>
      'Acceptances, declines, new requests';

  @override
  String get profileNotifyMessages => 'New messages';

  @override
  String get profileNotifyMessagesSubtitle => 'Direct chat notifications';

  @override
  String get profilePrivacyTitle => 'Privacy first';

  @override
  String get profilePrivacyMessage =>
      'Your contact details stay private until you accept a connection.';

  @override
  String get profileDangerZone => 'Danger zone';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get profileDeleteAccountWarning =>
      'Removing your account will erase all your data. This action is permanent.';

  @override
  String get profileDeleting => 'Deleting…';

  @override
  String get profileDeleteMyAccount => 'Delete my account';

  @override
  String get matchCompatibilityTitle => 'Compatibility';

  @override
  String get matchUnavailableTitle => 'This profile isn\'t available';

  @override
  String get matchUnavailableMessage =>
      'Only people looking for a room, or who share a housing request with you, can be viewed.';

  @override
  String get matchGoBack => 'Go back';

  @override
  String get matchMemberFallback => 'ColoHouse member';

  @override
  String get matchWhyThisScore => 'Why this score';

  @override
  String get matchScoreBreakdown => 'Score breakdown';

  @override
  String get matchBreakdownHint =>
      'Points per criterion, 100 in total. A missing preference counts as half.';

  @override
  String matchAboutName(String name) {
    return 'About $name';
  }

  @override
  String get matchAboutThem => 'About them';

  @override
  String get matchReasonSmoking => 'Your smoking habits don\'t match';

  @override
  String get matchReasonBudget => 'Your budgets are more than 30 % apart';

  @override
  String get matchReasonMoveInDate =>
      'Your move-in dates are more than 60 days apart';

  @override
  String get matchReasonNotLooking =>
      'They aren\'t looking for a room right now';

  @override
  String get matchReasonDefault => 'Some of your must-haves don\'t match';

  @override
  String get matchNotCompatible => 'Not a compatible roommate';

  @override
  String get matchLoadError => 'Couldn\'t load roommates';

  @override
  String get matchEmptyTitle => 'No compatible roommates yet';

  @override
  String get matchEmptyMessage =>
      'Fill in your lifestyle preferences and turn on \'Looking for a room\' so others can find you too.';

  @override
  String get matchSetPreferences => 'Set my preferences';

  @override
  String matchListHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count compatible roommates · best first',
      one: '1 compatible roommate · best first',
    );
    return '$_temp0';
  }

  @override
  String get matchPreferences => 'Preferences';

  @override
  String get matchNoMatchesYet => 'No matches yet';

  @override
  String get matchNoMatchesSubtitle =>
      'Fill in your lifestyle preferences to meet compatible roommates.';

  @override
  String get matchSetUp => 'Set up';

  @override
  String get matchGreat => 'Great match';

  @override
  String get matchGood => 'Good match';

  @override
  String get matchLow => 'Low match';

  @override
  String matchScoreSemantics(int score) {
    return 'Compatibility $score out of 100';
  }

  @override
  String get matchCaption => 'match';

  @override
  String get matchCriterionBudget => 'Budget';

  @override
  String get matchCriterionSleepSchedule => 'Sleep schedule';

  @override
  String get matchCriterionCleanliness => 'Cleanliness';

  @override
  String get matchCriterionNoiseTolerance => 'Noise tolerance';

  @override
  String get matchCriterionSmoking => 'Smoking';

  @override
  String get matchCriterionDistance => 'Distance';

  @override
  String matchPoints(String points, int max) {
    return '$points / $max pts';
  }

  @override
  String get matchNotFilledYet => 'Not filled in yet (counted as half)';

  @override
  String get matchDistanceUnknown => 'Distance: Unknown';

  @override
  String get matchSameCity => 'Same city';

  @override
  String matchDistanceBetweenCities(String km) {
    return 'Distance between your cities: $km km';
  }

  @override
  String matchYouThem(String you, String them) {
    return 'You: $you · Them: $them';
  }

  @override
  String get matchNotSet => 'Not set';

  @override
  String matchBudgetPerMonth(String amount) {
    return '$amount / month';
  }

  @override
  String get matchSleepEarly => 'Early bird';

  @override
  String get matchSleepNormal => 'Normal';

  @override
  String get matchSleepLate => 'Night owl';

  @override
  String get matchSmoker => 'Smoker';

  @override
  String get matchNonSmoker => 'Non-smoker';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatTabMessages => 'Messages';

  @override
  String get chatTabRequests => 'Requests';

  @override
  String get chatTabSent => 'Sent';

  @override
  String get chatMember => 'ColoHouse member';

  @override
  String get chatToday => 'Today';

  @override
  String get chatYesterday => 'Yesterday';

  @override
  String get chatTimeNow => 'now';

  @override
  String chatTimeMinutes(int count) {
    return '$count min';
  }

  @override
  String chatTimeHours(int count) {
    return '$count h';
  }

  @override
  String get chatStatusPending => 'Pending';

  @override
  String get chatStatusAccepted => 'Accepted';

  @override
  String get chatStatusDeclined => 'Declined';

  @override
  String get chatStatusCancelled => 'Cancelled';

  @override
  String get chatStatusCompleted => 'Completed';

  @override
  String get chatMessageCopied => 'Message copied';

  @override
  String get chatSending => 'Sending';

  @override
  String get chatRead => 'Read';

  @override
  String get chatComposerHint => 'Write a message...';

  @override
  String get chatSend => 'Send';

  @override
  String get chatOpenError => 'Could not open this chat. Try again.';

  @override
  String get chatUnavailable => 'This chat is no longer available';

  @override
  String get chatBackToChats => 'Back to my chats';

  @override
  String get chatLoginAgainTitle => 'Log in again to chat';

  @override
  String get chatLoginAgainMessage =>
      'The chat needs a login with your email or Google account. Log out, then log in again with email or Google.';

  @override
  String get chatLogOut => 'Log out';

  @override
  String get chatNoAccess =>
      'You don\'t have access to this chat. Log out and log in again, then retry.';

  @override
  String get chatMessagesLoadError =>
      'Could not load the messages. Check your connection and try again.';

  @override
  String chatMessageTooLong(int max) {
    return 'Your message is too long ($max characters max).';
  }

  @override
  String get chatSendDenied =>
      'You can\'t send messages in this chat. Log out and log in again.';

  @override
  String get chatSendFailed =>
      'Message not sent. Check your connection and try again.';

  @override
  String get chatSayHello => 'Say hello 👋';

  @override
  String chatStartConversation(String title) {
    return 'Start the conversation about \"$title\".';
  }

  @override
  String chatStartConversationWith(String name, String title) {
    return 'Start the conversation with $name about \"$title\".';
  }

  @override
  String get chatListLoadError => 'Could not load your chats.';

  @override
  String get chatNoConversations => 'No conversations yet';

  @override
  String get chatNoConversationsMessage =>
      'When a host accepts a request, your chat opens here.';

  @override
  String chatYouPrefix(String message) {
    return 'You: $message';
  }

  @override
  String get chatRequestsLoadError => 'Could not load your requests.';

  @override
  String get chatRequestsEmptyTitle => 'No requests yet';

  @override
  String get chatRequestsEmptyMessage =>
      'When someone asks for one of your rooms, the request shows up here.';

  @override
  String get chatIncomingRequest => 'INCOMING REQUEST';

  @override
  String get chatActionRequired => 'Action Required';

  @override
  String chatRequestFor(String title) {
    return 'Request for $title';
  }

  @override
  String chatRequestFrom(String name) {
    return 'From: $name';
  }

  @override
  String get chatReviewRequest => 'Review Request';

  @override
  String get chatReceivedRequests => 'RECEIVED REQUESTS';

  @override
  String chatWants(String title) {
    return 'Wants: $title';
  }

  @override
  String get chatDecline => 'Decline';

  @override
  String get chatAccept => 'Accept';

  @override
  String get chatContactUnlocked => 'Contact Unlocked';

  @override
  String chatPhone(String phone) {
    return 'Phone: $phone';
  }

  @override
  String chatAddress(String address) {
    return 'Address: $address';
  }

  @override
  String get chatNotAvailable => 'N/A';

  @override
  String get chatCompatibility => 'Compatibility';

  @override
  String get chatOpenChat => 'Open chat';

  @override
  String chatRequestFromTitle(String name) {
    return 'Request from $name';
  }

  @override
  String get chatNoMessage => 'No message.';

  @override
  String chatRequestAccepted(String name) {
    return 'Request accepted. You can now chat with $name.';
  }

  @override
  String get chatRequestDeclined => 'Request declined.';

  @override
  String get chatAcceptSuccess => 'Request accepted.';

  @override
  String chatErrorDetails(String error) {
    return 'Error: $error';
  }

  @override
  String get chatCancelRequestTitle => 'Cancel Request?';

  @override
  String get chatCancelRequestMessage =>
      'Are you sure you want to withdraw this request?';

  @override
  String get chatNo => 'No';

  @override
  String get chatYesCancel => 'Yes, Cancel';

  @override
  String get chatRequestCancelled => 'Request cancelled';

  @override
  String get chatSentLoadError => 'Could not load your sent requests.';

  @override
  String get chatSentEmptyTitle => 'No sent requests';

  @override
  String get chatSentEmptyMessage =>
      'When you request a room, it will appear here.';

  @override
  String chatRequestTo(String name) {
    return 'To: $name';
  }

  @override
  String get chatRequestAcceptedBadge => 'Request Accepted!';

  @override
  String get chatCancelRequest => 'Cancel Request';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifMarkAllRead => 'Mark all as read';

  @override
  String get notifAllMarkedRead => 'All notifications marked as read';

  @override
  String get notifToday => 'Today';

  @override
  String get notifEarlier => 'Earlier';

  @override
  String get notifEmptyTitle => 'No notifications yet';

  @override
  String get notifEmptyMessage =>
      'New housing requests, answers to your requests and new messages will show up here.';

  @override
  String get notifLoadError => 'Couldn\'t load your notifications';

  @override
  String get notifJustNow => 'just now';

  @override
  String notifMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String notifHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h ago',
      one: '1 h ago',
    );
    return '$_temp0';
  }

  @override
  String get notifYesterday => 'yesterday';

  @override
  String notifBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications ($count unread)',
      one: 'Notifications (1 unread)',
    );
    return '$_temp0';
  }

  @override
  String get listingAddPhotos => 'Add photos';

  @override
  String get listingPhotosAdded => 'Photos added';

  @override
  String get aiDraftButton => 'Write my listing with AI';

  @override
  String get aiDraftAgain => 'Write it again';

  @override
  String get aiDraftSubtitle =>
      'Gemini looks at your photos and fills in the form for you. You check it before publishing.';

  @override
  String get aiDraftLoading => 'Gemini is looking at your photos…';

  @override
  String get aiDraftDone =>
      'Filled in by AI from your photos. Check everything before publishing.';

  @override
  String aiDraftRent(int rent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count similar listings',
      one: '1 similar listing',
    );
    return 'Suggested rent: $rent TND, from $_temp0.';
  }

  @override
  String aiDraftIncluded(String items) {
    return 'Included: $items';
  }

  @override
  String get aiDraftNotRoom =>
      'These photos don\'t show the inside of a room. Add photos of the room itself.';

  @override
  String get aiDraftUnavailable =>
      'The AI is unavailable right now. Fill in the form yourself.';
}
