// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ColoHouse';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSearch => 'بحث';

  @override
  String get navPost => 'نشر';

  @override
  String get navChat => 'الرسائل';

  @override
  String get navProfile => 'حسابي';

  @override
  String get drawerOpenMenu => 'فتح القائمة';

  @override
  String get drawerHome => 'الرئيسية';

  @override
  String get drawerSearch => 'البحث عن سكن';

  @override
  String get drawerPostListing => 'نشر إعلان';

  @override
  String get drawerMessages => 'الرسائل';

  @override
  String get drawerRoommates => 'شركاء سكن متوافقون';

  @override
  String get drawerNotifications => 'الإشعارات';

  @override
  String get drawerPreferences => 'تفضيلات السكن المشترك';

  @override
  String get drawerSettings => 'الإعدادات';

  @override
  String get drawerDarkMode => 'الوضع الداكن';

  @override
  String get drawerLanguage => 'اللغة';

  @override
  String get drawerLogout => 'تسجيل الخروج';

  @override
  String get languageTitle => 'اختر اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageArabic => 'العربية';

  @override
  String get themeSwitchToLight => 'التبديل إلى الوضع الفاتح';

  @override
  String get themeSwitchToDark => 'التبديل إلى الوضع الداكن';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonError => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get drawerProfile => 'ملفي الشخصي';

  @override
  String get adLabel => 'إعلان';

  @override
  String get postSuccessTitle => 'تم نشر الإعلان!';

  @override
  String get postSuccessMessage => 'يمكن للطلاب الآن العثور على مسكنك.';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsLanguageSubtitle => 'لغة التطبيق والإشعارات';

  @override
  String get validationRequired => 'حقل مطلوب';

  @override
  String validationFieldRequired(String field) {
    return '$field مطلوب';
  }

  @override
  String validationFieldTooLong(String field) {
    return '$field طويل جدًا';
  }

  @override
  String get validationEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get validationEmailInvalid =>
      'أدخل بريدًا إلكترونيًا صالحًا (مثال: you@example.com)';

  @override
  String get validationPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get validationPasswordLength => 'استخدم 8 أحرف على الأقل';

  @override
  String get validationPasswordLetter => 'أضف حرفًا واحدًا على الأقل';

  @override
  String get validationPasswordDigit => 'أضف رقمًا واحدًا على الأقل';

  @override
  String validationMinChars(int min) {
    return 'استخدم $min أحرف على الأقل';
  }

  @override
  String validationMaxChars(int max) {
    return 'استخدم $max حرفًا كحد أقصى';
  }

  @override
  String get validationWholeNumber => 'أدخل عددًا صحيحًا';

  @override
  String validationMinValue(int min) {
    return 'يجب أن يكون $min على الأقل';
  }

  @override
  String validationMaxValue(int max) {
    return 'يجب ألا يتجاوز $max';
  }

  @override
  String get validationDecimal => 'أدخل رقمًا، مثال: 3.5';

  @override
  String get validationMoreThanZero => 'يجب أن يكون أكبر من 0';

  @override
  String validationMaxKm(int max) {
    return 'يجب ألا يتجاوز $max كم';
  }

  @override
  String get authFirstName => 'الاسم';

  @override
  String get authLastName => 'اللقب';

  @override
  String get aiSearchTooltip => 'البحث بالذكاء الاصطناعي';

  @override
  String get aiSearchTitle => 'البحث بالذكاء الاصطناعي';

  @override
  String get aiSearchSubtitle => 'صف المسكن الذي تريده بكلماتك، بأي لغة.';

  @override
  String get aiSearchHint =>
      'مثال: غرفة خاصة في تونس بأقل من 400 دينار لشهر جانفي';

  @override
  String get aiSearchExample1 => 'غرفة خاصة في تونس بأقل من 400 دينار';

  @override
  String get aiSearchExample2 => 'أرخص ستوديو في سوسة';

  @override
  String get aiSearchExample3 => 'غرفة مشتركة متاحة في جانفي';

  @override
  String get aiSearchButton => 'ابحث عن إعلانات';

  @override
  String get aiSearchLoading => 'جارٍ فهم طلبك…';

  @override
  String get aiSearchApplied =>
      'تم ضبط الفلاتر بالذكاء الاصطناعي. يمكنك تعديلها في أي وقت.';

  @override
  String get aiSearchFallbackNotice =>
      'الذكاء الاصطناعي غير متاح حاليًا، تم استخدام بحث بسيط.';

  @override
  String get aiExplainButton => 'اشرح هذا التوافق بالذكاء الاصطناعي';

  @override
  String get aiExplainLoading => 'جارٍ كتابة الشرح…';

  @override
  String get aiExplainTitle => 'شرح الذكاء الاصطناعي';

  @override
  String get aiExplainFallbackTitle => 'ملخص';

  @override
  String get aiExplainDisclaimer =>
      'يحسب ColoHouse النتيجة، والذكاء الاصطناعي يشرحها فقط.';

  @override
  String get authErrorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get authErrorServerUnreachable =>
      'تعذّر الوصول إلى الخادم. هل الخادم الخلفي قيد التشغيل؟';

  @override
  String get authErrorServerSlow =>
      'يستغرق الخادم وقتًا طويلًا للرد. حاول مرة أخرى.';

  @override
  String get authErrorSessionExpired =>
      'انتهت صلاحية جلستك. سجّل الدخول مرة أخرى.';

  @override
  String get authErrorGoogleNoToken =>
      'لم يُرجع Google رمز التعريف. حاول مرة أخرى.';

  @override
  String authErrorGoogleFailedCode(String code) {
    return 'فشل تسجيل الدخول عبر Google ($code). حاول مرة أخرى.';
  }

  @override
  String get authErrorGoogleFailed =>
      'فشل تسجيل الدخول عبر Google. يرجى المحاولة مرة أخرى.';

  @override
  String get authErrorInvalidEmail => 'عنوان البريد الإلكتروني هذا غير صالح.';

  @override
  String get authErrorUserDisabled => 'تم تعطيل هذا الحساب.';

  @override
  String get authErrorEmailInUse =>
      'يوجد حساب بهذا البريد الإلكتروني بالفعل. سجّل الدخول بدلًا من ذلك.';

  @override
  String get authErrorWeakPassword =>
      'كلمة المرور ضعيفة جدًا (6 أحرف على الأقل).';

  @override
  String get authErrorTooManyRequests =>
      'محاولات كثيرة جدًا. انتظر قليلًا ثم حاول مرة أخرى.';

  @override
  String get authErrorNoInternet => 'لا يوجد اتصال بالإنترنت.';

  @override
  String get authErrorOtherSignInMethod =>
      'هذا البريد الإلكتروني مستخدم بالفعل مع طريقة تسجيل دخول أخرى.';

  @override
  String get authErrorMethodNotEnabled =>
      'طريقة تسجيل الدخول هذه غير مفعّلة في Firebase.';

  @override
  String get authErrorFailed => 'فشلت المصادقة. حاول مرة أخرى.';

  @override
  String get authErrorSendEmail => 'تعذّر إرسال الرسالة. حاول مرة أخرى.';

  @override
  String get authErrorNoAccountForEmail =>
      'لا يوجد حساب يستخدم هذا البريد الإلكتروني.';

  @override
  String get authLoginTitle => 'مرحبًا بعودتك';

  @override
  String get authLoginSubtitle => 'سجّل الدخول لمواصلة البحث عن سكن';

  @override
  String get authTrustedPlatform => 'منصة سكن موثوقة';

  @override
  String get authEmailLabel => 'البريد الإلكتروني';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authLogIn => 'تسجيل الدخول';

  @override
  String get authNoAccount => 'ليس لديك حساب؟';

  @override
  String get authRegisterLink => 'سجّل الآن';

  @override
  String get authPrivacyProtected => 'خصوصيتك وهويتك محميّتان';

  @override
  String get authVerifyEmailFirst => 'تحقّق من بريدك الإلكتروني أولًا';

  @override
  String authResetLinkSent(String email) {
    return 'إذا كان هناك حساب للبريد $email، فسيصلك رابط إعادة التعيين قريبًا.';
  }

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authRegisterTagline => 'السكن المشترك، بكل بساطة';

  @override
  String get authRegisterHeading => 'انضم إلى Colohouse';

  @override
  String get authRegisterSubtitle => 'اعثر على سكن وشركاء سكن يناسبونك';

  @override
  String get authPasswordHint => '8 أحرف على الأقل، حرف ورقم';

  @override
  String get authPasswordWeak => 'ضعيفة';

  @override
  String get authPasswordFair => 'متوسطة';

  @override
  String get authPasswordStrong => 'قوية';

  @override
  String get authConfirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get authConfirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get authConfirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get authPasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authVerifyInfoTitle => 'تحقّق من بريدك الإلكتروني للبدء';

  @override
  String get authVerifyInfoBody =>
      'سنرسل إليك رابطًا لتأكيد عنوانك، ثم يمكنك العثور على شركاء سكن وإعلانات.';

  @override
  String get authHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get authTermsNotice =>
      'بالتسجيل، فإنك توافق على شروط الخدمة وإرشادات المجتمع الخاصة بـ Colohouse.';

  @override
  String get authSplashSubtitle => 'اعثر على بيتك القادم';

  @override
  String get authSplashTagline => 'السكن المشترك بكل بساطة';

  @override
  String get authVerifyTitle => 'تفقّد بريدك الوارد';

  @override
  String get authVerifySentTo => 'أرسلنا رابط تحقق إلى';

  @override
  String get authVerifyYourEmail => 'عنوان بريدك الإلكتروني';

  @override
  String get authVerifyStep1 =>
      'افتح الرسالة الواردة من Colohouse (تحقّق من مجلد الرسائل غير المرغوب فيها أيضًا).';

  @override
  String get authVerifyStep2 => 'اضغط على رابط التحقق داخلها.';

  @override
  String authVerifyStep3(String button) {
    return 'عد إلى هنا واضغط على «$button».';
  }

  @override
  String get authVerifiedButton => 'لقد تحققت من بريدي';

  @override
  String get authUseAnotherAccount => 'استخدام حساب آخر';

  @override
  String get authResendEmail => 'إعادة إرسال الرسالة';

  @override
  String authResendEmailIn(int seconds) {
    return 'إعادة إرسال الرسالة بعد $seconds ث';
  }

  @override
  String get authEmailNotVerifiedYet =>
      'لم يتم التحقق من بريدك الإلكتروني بعد. انقر على الرابط في الرسالة.';

  @override
  String get authVerificationEmailResent => 'رسالة تحقق جديدة في طريقها إليك.';

  @override
  String get authResetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get authResetPasswordBody =>
      'أدخل البريد الإلكتروني لحسابك وسنرسل إليك رابطًا لاختيار كلمة مرور جديدة.';

  @override
  String get authSendLink => 'إرسال الرابط';

  @override
  String get authContinueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get authConnecting => 'جارٍ الاتصال…';

  @override
  String get authOr => 'أو';

  @override
  String get homeGreetingMorning => 'صباح الخير';

  @override
  String get homeGreetingAfternoon => 'نهارك سعيد';

  @override
  String get homeGreetingEvening => 'مساء الخير';

  @override
  String homeGreetingWithName(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String get homeSubtitle => 'إليك ما يحدث بالقرب منك';

  @override
  String get homeRecentListings => 'أحدث الإعلانات';

  @override
  String get homeListingsLoadError => 'تعذّر تحميل الإعلانات.';

  @override
  String get homeNoListingsTitle => 'لا توجد إعلانات بعد';

  @override
  String get homeNoListingsSubtitle => 'كن أول من ينشر غرفة!';

  @override
  String get homePotentialRoommates => 'شركاء سكن محتملون';

  @override
  String get homeSearchBarHint => 'ابحث عن سكن أو منطقة أو شريك سكن…';

  @override
  String get homeActionBrowse => 'تصفّح';

  @override
  String get homeRoommates => 'شركاء السكن';

  @override
  String get homeActionPost => 'نشر';

  @override
  String get homeActionPreferences => 'التفضيلات';

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeVerificationMessage =>
      'أكمل ملفك الشخصي لتوثيق حسابك والاستفادة من جميع الميزات.';

  @override
  String get homeVerificationFix => 'إكمال';

  @override
  String get homeSearchHint => 'ابحث عن غرف أو مناطق...';

  @override
  String get homeTabRooms => 'غرف ومساكن';

  @override
  String homePlacesFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم العثور على $count مكان',
      many: 'تم العثور على $count مكانًا',
      few: 'تم العثور على $count أماكن',
      two: 'تم العثور على مكانين',
      one: 'تم العثور على مكان واحد',
      zero: 'لم يتم العثور على أي مكان',
    );
    return '$_temp0';
  }

  @override
  String get homeSearching => 'جارٍ البحث...';

  @override
  String get homeClearFilters => 'مسح التصفية';

  @override
  String get homeFilters => 'التصفية';

  @override
  String get homeViewList => 'قائمة';

  @override
  String get homeViewMap => 'خريطة';

  @override
  String get homeNoMatchingListings =>
      'لا توجد إعلانات تطابق معايير التصفية هذه.';

  @override
  String get homeNoListingsFound => 'لم يتم العثور على أي إعلان.';

  @override
  String get homePostSelectCity => 'يرجى اختيار مدينة';

  @override
  String get homePostPhotoRequired => 'يرجى إضافة صورة واحدة على الأقل';

  @override
  String get homePostTitle => 'نشر إعلان';

  @override
  String get homePostPhotos => 'الصور';

  @override
  String get homePostPhotosHint => 'ستكون الصورة الأولى صورة الغلاف';

  @override
  String get homePostCover => 'الغلاف';

  @override
  String get homePostAddPhoto => 'إضافة صورة';

  @override
  String get homePostDetails => 'تفاصيل الإعلان';

  @override
  String get homePostTitleLabel => 'عنوان الإعلان';

  @override
  String get homePostTitleHint => 'مثال: غرفة خاصة مشمسة';

  @override
  String get homePostDescription => 'الوصف';

  @override
  String get homePostRent => 'الإيجار (TND)';

  @override
  String get homePostDeposit => 'مبلغ التأمين (TND)';

  @override
  String get homeRoomType => 'نوع الغرفة';

  @override
  String get homeRoomPrivateRoom => 'غرفة خاصة';

  @override
  String get homeRoomSharedRoom => 'غرفة مشتركة';

  @override
  String get homeRoomPrivate => 'خاصة';

  @override
  String get homeRoomShared => 'مشتركة';

  @override
  String get homeRoomStudio => 'استوديو';

  @override
  String get homePostAvailableFrom => 'متاح ابتداءً من';

  @override
  String get homePostLocation => 'الموقع';

  @override
  String get homeCity => 'المدينة';

  @override
  String get homeCitiesLoadError => 'تعذّر تحميل المدن.';

  @override
  String get homePostAddress => 'العنوان الدقيق';

  @override
  String get homePostAddressHint => 'اسم الشارع، المبنى...';

  @override
  String get homePostPinpoint => 'حدّد الموقع بدقة:';

  @override
  String get homePostRules => 'قواعد السكن';

  @override
  String get homePostRulesHint =>
      'مثال: ممنوع التدخين، ممنوع الحيوانات الأليفة، الهدوء بعد الساعة 10 مساءً...';

  @override
  String get homePostPublish => 'نشر الإعلان';

  @override
  String homeCardAvailable(String date) {
    return 'متاح من $date';
  }

  @override
  String get homeCardVerifiedHost => 'مضيف موثّق';

  @override
  String get homeCardSharedBath => 'حمام مشترك';

  @override
  String get homePerMonth => 'شهريًا';

  @override
  String get homeCardUtilitiesIncluded => 'جميع الفواتير مشمولة';

  @override
  String get homeCardExplore => 'استكشف';

  @override
  String get homeFilterAny => 'الكل';

  @override
  String get homeFilterRentError =>
      'يجب أن يكون الحد الأدنى للإيجار أقل من الحد الأقصى';

  @override
  String get homeFilterAnyCity => 'كل المدن';

  @override
  String get homeFilterMonthlyRent => 'الإيجار الشهري (TND)';

  @override
  String get homeFilterMin => 'الأدنى';

  @override
  String get homeFilterMax => 'الأقصى';

  @override
  String get homeFilterNoLimit => 'بلا حد';

  @override
  String get homeFilterAvailableBy => 'متاح بحلول';

  @override
  String get homeFilterAnyDate => 'أي تاريخ';

  @override
  String get homeFilterDistance => 'المسافة';

  @override
  String get homeFilterChooseCity => 'اختر مدينة للبحث حسب المسافة';

  @override
  String get homeFilterAnyDistance => 'أي مسافة';

  @override
  String homeFilterWithinKm(int km) {
    return 'في حدود $km كم من وسط المدينة';
  }

  @override
  String homeKm(String km) {
    return '$km كم';
  }

  @override
  String get homeFilterSortBy => 'ترتيب حسب';

  @override
  String get homeSortNewest => 'الأحدث أولًا';

  @override
  String get homeSortPriceLow => 'السعر: من الأقل إلى الأعلى';

  @override
  String get homeSortPriceHigh => 'السعر: من الأعلى إلى الأقل';

  @override
  String get homeSortDistance => 'المسافة من وسط المدينة';

  @override
  String get homeFilterReset => 'إعادة تعيين';

  @override
  String get homeFilterApply => 'تطبيق التصفية';

  @override
  String get homeMapAttribution => 'مساهمو OpenStreetMap';

  @override
  String get homeMapNoResults => 'لا توجد إعلانات تطابق بحثك.';

  @override
  String homeMapMissingLocation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعلان بدون موقع وتظهر في القائمة فقط.',
      many: '$count إعلانًا بدون موقع وتظهر في القائمة فقط.',
      few: '$count إعلانات بدون موقع وتظهر في القائمة فقط.',
      two: 'إعلانان بدون موقع ويظهران في القائمة فقط.',
      one: 'إعلان واحد بدون موقع ويظهر في القائمة فقط.',
    );
    return '$_temp0';
  }

  @override
  String homeMapPlacesAtSpot(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان في هذا الموقع',
      many: '$count مكانًا في هذا الموقع',
      few: '$count أماكن في هذا الموقع',
      two: 'مكانان في هذا الموقع',
      one: 'مكان واحد في هذا الموقع',
    );
    return '$_temp0';
  }

  @override
  String get listingSendApplicationTitle => 'إرسال طلب';

  @override
  String listingSendApplicationMessage(String name) {
    return 'أرسل رسالة إلى $name لطلب هذه الغرفة.';
  }

  @override
  String get listingApplicationHint => 'مرحبًا، أنا مهتم...';

  @override
  String get listingApplyNow => 'تقدّم الآن';

  @override
  String get listingApplicationSent => 'تم إرسال طلبك بنجاح!';

  @override
  String get listingDeleteTitle => 'حذف الإعلان؟';

  @override
  String get listingDeleteMessage =>
      'سيُخفى الإعلان من نتائج البحث. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get listingDelete => 'حذف';

  @override
  String get listingDeleted => 'تم حذف الإعلان';

  @override
  String get listingEditPauseMenu => 'تعديل / إيقاف الإعلان مؤقتًا';

  @override
  String get listingDeleteMenu => 'حذف الإعلان';

  @override
  String listingPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة',
      few: '$count صور',
      two: 'صورتان',
      one: 'صورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get listingVerifiedHost => 'مضيف موثّق';

  @override
  String get listingPerMonth => '/ الشهر';

  @override
  String get listingPerMonthShort => '/ الشهر';

  @override
  String get listingUtilitiesIncluded => 'الفواتير مشمولة';

  @override
  String get listingRefundableDeposit => 'تأمين قابل للاسترداد';

  @override
  String listingAvailableFrom(String date) {
    return 'متاح من $date';
  }

  @override
  String listingDistanceAway(String distance) {
    return 'على بُعد $distance كم';
  }

  @override
  String get listingAboutPlace => 'عن هذا السكن';

  @override
  String get listingPhotoGallery => 'معرض الصور';

  @override
  String get listingHouseRules => 'قواعد السكن';

  @override
  String get listingNeighborhood => 'الحي';

  @override
  String listingHostName(String name) {
    return 'المضيف: $name';
  }

  @override
  String get listingSending => 'جارٍ الإرسال...';

  @override
  String get listingApplyAgain => 'تقدّم مجددًا';

  @override
  String get listingPreviousRequestDeclined => 'رفض المضيف طلبك السابق.';

  @override
  String get listingPreviousRequestCancelled => 'لقد ألغيت طلبك السابق.';

  @override
  String listingPreviousRequestStatus(String status) {
    return 'حالة طلبك السابق: $status';
  }

  @override
  String get listingRequestPending => 'الطلب قيد الانتظار';

  @override
  String get listingRequestAccepted => 'تم قبول الطلب';

  @override
  String get listingRequestDeclined => 'تم رفض الطلب';

  @override
  String get listingRequestCancelled => 'تم إلغاء الطلب';

  @override
  String listingRequestStatus(String status) {
    return 'الطلب: $status';
  }

  @override
  String get listingRoomPrivate => 'غرفة خاصة';

  @override
  String get listingRoomShared => 'غرفة مشتركة';

  @override
  String get listingRoomStudio => 'استوديو';

  @override
  String get listingDeletePhotoTitle => 'حذف الصورة؟';

  @override
  String get listingDeletePhotoMessage => 'هل تريد بالتأكيد إزالة هذه الصورة؟';

  @override
  String get listingPhotoDeleted => 'تم حذف الصورة';

  @override
  String get listingUpdated => 'تم تحديث الإعلان!';

  @override
  String get listingEditTitle => 'تعديل الإعلان';

  @override
  String get listingCurrentPhotos => 'الصور الحالية';

  @override
  String get listingRemovePhotoHint => 'اضغط على X لإزالة صورة';

  @override
  String get listingCoverBadge => 'الغلاف';

  @override
  String get listingActiveToggle => 'الإعلان نشط';

  @override
  String get listingActiveToggleHint => 'أوقفه لتعليق الإعلان وإخفائه من البحث';

  @override
  String get listingTitleLabel => 'عنوان الإعلان';

  @override
  String get listingDescriptionLabel => 'الوصف';

  @override
  String get listingRentLabel => 'الإيجار (TND)';

  @override
  String get listingDepositLabel => 'التأمين (TND)';

  @override
  String get listingAddressLabel => 'العنوان الدقيق';

  @override
  String get listingSaveChanges => 'حفظ التغييرات';

  @override
  String get profileMyProfile => 'ملفي الشخصي';

  @override
  String get profileEditProfile => 'تعديل الملف الشخصي';

  @override
  String get profileYourName => 'اسمك';

  @override
  String get profilePersonalInfo => 'المعلومات الشخصية';

  @override
  String get profilePhone => 'الهاتف';

  @override
  String get profileBio => 'نبذة';

  @override
  String get profileBackground => 'المسار';

  @override
  String get profileInstitution => 'المؤسسة';

  @override
  String get profileOccupation => 'المهنة';

  @override
  String get profileCity => 'المدينة';

  @override
  String get profileNotSet => 'غير محدد';

  @override
  String profileErrorDetail(String error) {
    return 'خطأ: $error';
  }

  @override
  String get profileMyListings => 'إعلاناتي';

  @override
  String get profileListingActive => 'نشط';

  @override
  String get profileListingPaused => 'متوقف مؤقتًا';

  @override
  String get profileListingClosed => 'مغلق';

  @override
  String get profileSettingsPrivacy => 'الإعدادات والخصوصية';

  @override
  String get profileFooterTagline => 'Colohouse — اعثر على سكنك';

  @override
  String get profileVerified => 'حساب موثّق';

  @override
  String get profileNotVerified => 'غير موثّق — أكمل ملفك الشخصي';

  @override
  String get profilePictureUpdated => 'تم تحديث صورة الملف الشخصي!';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي';

  @override
  String profileUnexpectedError(String error) {
    return 'خطأ غير متوقع: $error';
  }

  @override
  String get profileAccountVerified => 'حسابك موثّق.';

  @override
  String get profileVerificationHint =>
      'املأ ملفك الشخصي بالكامل. سيراجعه أحد المشرفين ويوثّق حسابك.';

  @override
  String get profileTapToChangePhoto => 'اضغط لتغيير الصورة';

  @override
  String get profilePhoneNumber => 'رقم الهاتف';

  @override
  String get profileBioHint => 'عرّف الآخرين بنفسك…';

  @override
  String get profileInstitutionLabel => 'المؤسسة / الجهة (اختياري)';

  @override
  String get profileInstitutionHint => 'شركة أو جامعة، أو اتركه فارغًا';

  @override
  String get profileOccupationLabel => 'المهنة / المجال (اختياري)';

  @override
  String get profileOccupationHint => 'مثلًا: مهندس، مصمم، طالب';

  @override
  String profileCitiesLoadError(String error) {
    return 'تعذّر تحميل المدن: $error';
  }

  @override
  String get profileCityOptional => 'المدينة (اختياري)';

  @override
  String get profileCityNone => 'بدون';

  @override
  String get profileSaveChanges => 'حفظ التغييرات';

  @override
  String get profilePreferencesSaved => 'تم حفظ التفضيلات';

  @override
  String get profileNoiseVeryQuiet => 'هادئ جدًا';

  @override
  String get profileNoiseLow => 'ضوضاء قليلة';

  @override
  String get profileNoiseModerate => 'معتدل';

  @override
  String get profileNoiseLively => 'حيوي';

  @override
  String get profileNoiseAny => 'أي ضوضاء مقبولة';

  @override
  String get profileCleanChilled => 'متساهل';

  @override
  String get profileCleanCasual => 'عفوي';

  @override
  String get profileCleanBalanced => 'متوازن';

  @override
  String get profileCleanOrganized => 'منظّم';

  @override
  String get profileCleanImmaculate => 'مرتّب للغاية';

  @override
  String get profileSectionHousing => 'السكن';

  @override
  String get profileBudgetLabel => 'الميزانية (شهريًا)';

  @override
  String get profileRoomTypeLabel => 'نوع الغرفة المفضّل';

  @override
  String get profileNoPreference => 'بدون تفضيل';

  @override
  String get profileRoomPrivate => 'غرفة خاصة';

  @override
  String get profileRoomShared => 'غرفة مشتركة';

  @override
  String get profileRoomStudio => 'استوديو';

  @override
  String get profileMaxDistanceLabel => 'أقصى مسافة عن وسط المدينة (كم)';

  @override
  String get profileSelectMoveInDate => 'اختر تاريخ الانتقال';

  @override
  String get profileClearDate => 'مسح التاريخ';

  @override
  String get profileSectionLifestyle => 'نمط الحياة';

  @override
  String get profileSleepScheduleLabel => 'مواعيد النوم';

  @override
  String get profileSleepEarly => 'مبكّر الاستيقاظ (قبل 7 صباحًا)';

  @override
  String get profileSleepNormal => 'عادي (7 صباحًا – 11 ليلًا)';

  @override
  String get profileSleepLate => 'يسهر ليلًا (بعد منتصف الليل)';

  @override
  String get profileNoiseTolerance => 'تحمّل الضوضاء';

  @override
  String get profileNoiseMin => 'هادئ';

  @override
  String get profileNoiseMax => 'الضجيج مقبول';

  @override
  String get profileCleanliness => 'النظافة';

  @override
  String get profileCleanMin => 'متساهل';

  @override
  String get profileCleanMax => 'مرتّب جدًا';

  @override
  String profileLabelValue(String label, int value) {
    return '$label: $value';
  }

  @override
  String get profileSectionPreferences => 'التفضيلات';

  @override
  String get profileSmoker => 'أنا مدخّن';

  @override
  String get profileSmokerSubtitle => 'يشمل التبغ والسجائر الإلكترونية';

  @override
  String get profileAcceptsSmokers => 'أقبل السكن مع مدخّن';

  @override
  String get profileAcceptsSmokersSubtitle => 'منفتح على شركاء سكن مدخّنين';

  @override
  String get profileLookingForRoom => 'أظهرني كباحث عن غرفة';

  @override
  String get profileLookingForRoomSubtitle =>
      'ظاهر للأشخاص الآخرين الذين يبحثون';

  @override
  String get profileSavePreferences => 'حفظ التفضيلات';

  @override
  String get profileDiscardChanges => 'تجاهل التغييرات';

  @override
  String get profileDeleteAccountTitle => 'حذف الحساب؟';

  @override
  String get profileDeleteAccountMessage =>
      'سيؤدي هذا إلى حذف حسابك وجميع بياناتك نهائيًا. لا يمكن التراجع عن ذلك.';

  @override
  String get profileDelete => 'حذف';

  @override
  String get profileDeleteAccountError =>
      'تعذّر حذف حسابك. يُرجى المحاولة مرة أخرى.';

  @override
  String get profileNotifications => 'الإشعارات';

  @override
  String get profilePushEnabled => 'تفعيل الإشعارات الفورية';

  @override
  String get profilePushEnabledSubtitle => 'تنبيهات للطلبات والرسائل';

  @override
  String get profileNotifyRequests => 'تحديثات طلبات السكن';

  @override
  String get profileNotifyRequestsSubtitle => 'القبول والرفض والطلبات الجديدة';

  @override
  String get profileNotifyMessages => 'رسائل جديدة';

  @override
  String get profileNotifyMessagesSubtitle => 'إشعارات المحادثات المباشرة';

  @override
  String get profilePrivacyTitle => 'الخصوصية أولًا';

  @override
  String get profilePrivacyMessage =>
      'تبقى بيانات الاتصال الخاصة بك سرّية حتى تقبل طلب تواصل.';

  @override
  String get profileDangerZone => 'منطقة الخطر';

  @override
  String get profileDeleteAccount => 'حذف الحساب';

  @override
  String get profileDeleteAccountWarning =>
      'حذف حسابك سيمحو جميع بياناتك. هذا الإجراء نهائي.';

  @override
  String get profileDeleting => 'جارٍ الحذف…';

  @override
  String get profileDeleteMyAccount => 'حذف حسابي';

  @override
  String get matchCompatibilityTitle => 'التوافق';

  @override
  String get matchUnavailableTitle => 'هذا الملف الشخصي غير متاح';

  @override
  String get matchUnavailableMessage =>
      'لا يمكن عرض إلا الأشخاص الذين يبحثون عن غرفة، أو الذين يجمعك بهم طلب سكن.';

  @override
  String get matchGoBack => 'رجوع';

  @override
  String get matchMemberFallback => 'عضو في ColoHouse';

  @override
  String get matchWhyThisScore => 'سبب هذه النتيجة';

  @override
  String get matchScoreBreakdown => 'تفاصيل النتيجة';

  @override
  String get matchBreakdownHint =>
      'النقاط لكل معيار، والمجموع 100. التفضيل غير المحدد يُحتسب بنصف النقاط.';

  @override
  String matchAboutName(String name) {
    return 'نبذة عن $name';
  }

  @override
  String get matchAboutThem => 'نبذة عن هذا الشخص';

  @override
  String get matchReasonSmoking => 'عاداتكما في التدخين غير متوافقة';

  @override
  String get matchReasonBudget => 'الفرق بين ميزانيتيكما أكثر من 30%';

  @override
  String get matchReasonMoveInDate =>
      'الفرق بين تاريخي انتقالكما أكثر من 60 يومًا';

  @override
  String get matchReasonNotLooking => 'هذا الشخص لا يبحث عن غرفة حاليًا';

  @override
  String get matchReasonDefault => 'بعض شروطكما الأساسية غير متوافقة';

  @override
  String get matchNotCompatible => 'شريك سكن غير متوافق';

  @override
  String get matchLoadError => 'تعذّر تحميل شركاء السكن';

  @override
  String get matchEmptyTitle => 'لا يوجد شركاء سكن متوافقون بعد';

  @override
  String get matchEmptyMessage =>
      'املأ تفضيلات نمط حياتك وفعّل «أبحث عن غرفة» حتى يجدك الآخرون أيضًا.';

  @override
  String get matchSetPreferences => 'تحديد تفضيلاتي';

  @override
  String matchListHeader(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شريك سكن متوافق · الأفضل أولًا',
      many: '$count شريك سكن متوافق · الأفضل أولًا',
      few: '$count شركاء سكن متوافقين · الأفضل أولًا',
      two: 'شريكا سكن متوافقان · الأفضل أولًا',
      one: 'شريك سكن متوافق واحد · الأفضل أولًا',
    );
    return '$_temp0';
  }

  @override
  String get matchPreferences => 'التفضيلات';

  @override
  String get matchNoMatchesYet => 'لا يوجد توافق بعد';

  @override
  String get matchNoMatchesSubtitle =>
      'املأ تفضيلات نمط حياتك للتعرّف على شركاء سكن متوافقين.';

  @override
  String get matchSetUp => 'إعداد';

  @override
  String get matchGreat => 'توافق ممتاز';

  @override
  String get matchGood => 'توافق جيد';

  @override
  String get matchLow => 'توافق ضعيف';

  @override
  String matchScoreSemantics(int score) {
    return 'التوافق $score من 100';
  }

  @override
  String get matchCaption => 'توافق';

  @override
  String get matchCriterionBudget => 'الميزانية';

  @override
  String get matchCriterionSleepSchedule => 'مواعيد النوم';

  @override
  String get matchCriterionCleanliness => 'النظافة';

  @override
  String get matchCriterionNoiseTolerance => 'تحمّل الضوضاء';

  @override
  String get matchCriterionSmoking => 'التدخين';

  @override
  String get matchCriterionDistance => 'المسافة';

  @override
  String matchPoints(String points, int max) {
    return '$points / $max نقطة';
  }

  @override
  String get matchNotFilledYet => 'لم يُحدَّد بعد (يُحتسب بالنصف)';

  @override
  String get matchDistanceUnknown => 'المسافة: غير معروفة';

  @override
  String get matchSameCity => 'المدينة نفسها';

  @override
  String matchDistanceBetweenCities(String km) {
    return 'المسافة بين مدينتيكما: $km كم';
  }

  @override
  String matchYouThem(String you, String them) {
    return 'أنت: $you · الطرف الآخر: $them';
  }

  @override
  String get matchNotSet => 'غير محدد';

  @override
  String matchBudgetPerMonth(String amount) {
    return '$amount في الشهر';
  }

  @override
  String get matchSleepEarly => 'مبكّر الاستيقاظ';

  @override
  String get matchSleepNormal => 'عادي';

  @override
  String get matchSleepLate => 'يسهر ليلًا';

  @override
  String get matchSmoker => 'مدخّن';

  @override
  String get matchNonSmoker => 'غير مدخّن';

  @override
  String get chatTitle => 'محادثة';

  @override
  String get chatTabMessages => 'الرسائل';

  @override
  String get chatTabRequests => 'الطلبات';

  @override
  String get chatTabSent => 'المرسلة';

  @override
  String get chatMember => 'عضو في ColoHouse';

  @override
  String get chatToday => 'اليوم';

  @override
  String get chatYesterday => 'أمس';

  @override
  String get chatTimeNow => 'الآن';

  @override
  String chatTimeMinutes(int count) {
    return '$count د';
  }

  @override
  String chatTimeHours(int count) {
    return '$count س';
  }

  @override
  String get chatStatusPending => 'قيد الانتظار';

  @override
  String get chatStatusAccepted => 'مقبول';

  @override
  String get chatStatusDeclined => 'مرفوض';

  @override
  String get chatStatusCancelled => 'ملغى';

  @override
  String get chatStatusCompleted => 'مكتمل';

  @override
  String get chatMessageCopied => 'تم نسخ الرسالة';

  @override
  String get chatSending => 'جارٍ الإرسال';

  @override
  String get chatRead => 'مقروءة';

  @override
  String get chatComposerHint => 'اكتب رسالة...';

  @override
  String get chatSend => 'إرسال';

  @override
  String get chatOpenError => 'تعذّر فتح هذه المحادثة. حاول مرة أخرى.';

  @override
  String get chatUnavailable => 'لم تعد هذه المحادثة متاحة';

  @override
  String get chatBackToChats => 'العودة إلى محادثاتي';

  @override
  String get chatLoginAgainTitle => 'سجّل الدخول مجددًا للمحادثة';

  @override
  String get chatLoginAgainMessage =>
      'تتطلّب المحادثة تسجيل الدخول ببريدك الإلكتروني أو بحساب Google. سجّل الخروج، ثم سجّل الدخول مجددًا بالبريد الإلكتروني أو Google.';

  @override
  String get chatLogOut => 'تسجيل الخروج';

  @override
  String get chatNoAccess =>
      'ليس لديك صلاحية الوصول إلى هذه المحادثة. سجّل الخروج ثم سجّل الدخول مجددًا، ثم أعد المحاولة.';

  @override
  String get chatMessagesLoadError =>
      'تعذّر تحميل الرسائل. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String chatMessageTooLong(int max) {
    return 'رسالتك طويلة جدًا (الحد الأقصى $max حرف).';
  }

  @override
  String get chatSendDenied =>
      'لا يمكنك إرسال رسائل في هذه المحادثة. سجّل الخروج ثم سجّل الدخول مجددًا.';

  @override
  String get chatSendFailed =>
      'لم تُرسَل الرسالة. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get chatSayHello => 'قل مرحبًا 👋';

  @override
  String chatStartConversation(String title) {
    return 'ابدأ المحادثة حول «$title».';
  }

  @override
  String chatStartConversationWith(String name, String title) {
    return 'ابدأ المحادثة مع $name حول «$title».';
  }

  @override
  String get chatListLoadError => 'تعذّر تحميل محادثاتك.';

  @override
  String get chatNoConversations => 'لا توجد محادثات بعد';

  @override
  String get chatNoConversationsMessage =>
      'عندما يقبل صاحب السكن طلبًا، تُفتح محادثتك هنا.';

  @override
  String chatYouPrefix(String message) {
    return 'أنت: $message';
  }

  @override
  String get chatRequestsLoadError => 'تعذّر تحميل طلباتك.';

  @override
  String get chatRequestsEmptyTitle => 'لا توجد طلبات بعد';

  @override
  String get chatRequestsEmptyMessage =>
      'عندما يطلب أحدهم إحدى غرفك، يظهر الطلب هنا.';

  @override
  String get chatIncomingRequest => 'طلب وارد';

  @override
  String get chatActionRequired => 'إجراء مطلوب';

  @override
  String chatRequestFor(String title) {
    return 'طلب بخصوص $title';
  }

  @override
  String chatRequestFrom(String name) {
    return 'من: $name';
  }

  @override
  String get chatReviewRequest => 'مراجعة الطلب';

  @override
  String get chatReceivedRequests => 'الطلبات الواردة';

  @override
  String chatWants(String title) {
    return 'يريد: $title';
  }

  @override
  String get chatDecline => 'رفض';

  @override
  String get chatAccept => 'قبول';

  @override
  String get chatContactUnlocked => 'بيانات الاتصال متاحة';

  @override
  String chatPhone(String phone) {
    return 'الهاتف: $phone';
  }

  @override
  String chatAddress(String address) {
    return 'العنوان: $address';
  }

  @override
  String get chatNotAvailable => 'غير متوفر';

  @override
  String get chatCompatibility => 'التوافق';

  @override
  String get chatOpenChat => 'فتح المحادثة';

  @override
  String chatRequestFromTitle(String name) {
    return 'طلب من $name';
  }

  @override
  String get chatNoMessage => 'لا توجد رسالة.';

  @override
  String chatRequestAccepted(String name) {
    return 'تم قبول الطلب. يمكنك الآن التحدث مع $name.';
  }

  @override
  String get chatRequestDeclined => 'تم رفض الطلب.';

  @override
  String get chatAcceptSuccess => 'تم قبول الطلب.';

  @override
  String chatErrorDetails(String error) {
    return 'خطأ: $error';
  }

  @override
  String get chatCancelRequestTitle => 'إلغاء الطلب؟';

  @override
  String get chatCancelRequestMessage => 'هل تريد بالتأكيد سحب هذا الطلب؟';

  @override
  String get chatNo => 'لا';

  @override
  String get chatYesCancel => 'نعم، إلغاء';

  @override
  String get chatRequestCancelled => 'تم إلغاء الطلب';

  @override
  String get chatSentLoadError => 'تعذّر تحميل طلباتك المرسلة.';

  @override
  String get chatSentEmptyTitle => 'لا توجد طلبات مرسلة';

  @override
  String get chatSentEmptyMessage => 'عندما تطلب غرفة، سيظهر طلبك هنا.';

  @override
  String chatRequestTo(String name) {
    return 'إلى: $name';
  }

  @override
  String get chatRequestAcceptedBadge => 'تم قبول الطلب!';

  @override
  String get chatCancelRequest => 'إلغاء الطلب';

  @override
  String get notifTitle => 'الإشعارات';

  @override
  String get notifMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifAllMarkedRead => 'تم تحديد كل الإشعارات كمقروءة';

  @override
  String get notifToday => 'اليوم';

  @override
  String get notifEarlier => 'سابقًا';

  @override
  String get notifEmptyTitle => 'لا توجد إشعارات بعد';

  @override
  String get notifEmptyMessage =>
      'ستظهر هنا طلبات السكن الجديدة والردود على طلباتك والرسائل الجديدة.';

  @override
  String get notifLoadError => 'تعذّر تحميل إشعاراتك';

  @override
  String get notifJustNow => 'الآن';

  @override
  String notifMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String notifHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String get notifYesterday => 'أمس';

  @override
  String notifBellUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإشعارات ($count إشعار غير مقروء)',
      many: 'الإشعارات ($count إشعارًا غير مقروء)',
      few: 'الإشعارات ($count إشعارات غير مقروءة)',
      two: 'الإشعارات (إشعاران غير مقروءين)',
      one: 'الإشعارات (إشعار واحد غير مقروء)',
    );
    return '$_temp0';
  }

  @override
  String get listingAddPhotos => 'إضافة صور';

  @override
  String get listingPhotosAdded => 'تمت إضافة الصور';

  @override
  String get aiDraftButton => 'اكتب إعلاني بالذكاء الاصطناعي';

  @override
  String get aiDraftAgain => 'أعد الكتابة';

  @override
  String get aiDraftSubtitle =>
      'ينظر Gemini إلى صورك ويملأ النموذج نيابة عنك. راجعه قبل النشر.';

  @override
  String get aiDraftLoading => 'Gemini ينظر إلى صورك…';

  @override
  String get aiDraftDone =>
      'تمت التعبئة بالذكاء الاصطناعي من صورك. راجع كل شيء قبل النشر.';

  @override
  String aiDraftRent(int rent, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعلانًا مشابهًا',
      few: '$count إعلانات مشابهة',
      two: 'إعلانين مشابهين',
      one: 'إعلان مشابه واحد',
    );
    return 'الإيجار المقترح: $rent دينار، استنادًا إلى $_temp0.';
  }

  @override
  String aiDraftIncluded(String items) {
    return 'يشمل: $items';
  }

  @override
  String get aiDraftNotRoom =>
      'هذه الصور لا تُظهر داخل غرفة. أضف صورًا للغرفة نفسها.';

  @override
  String get aiDraftUnavailable =>
      'الذكاء الاصطناعي غير متاح حاليًا. املأ النموذج بنفسك.';
}
