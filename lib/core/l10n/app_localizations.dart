import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Sabil Life'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get navFavorites;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search schools, activities…'**
  String get searchHint;

  /// No description provided for @searchTutorsHint.
  ///
  /// In en, this message translates to:
  /// **'Search tutors, subjects…'**
  String get searchTutorsHint;

  /// No description provided for @nearYou.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get nearYou;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @popularInDoha.
  ///
  /// In en, this message translates to:
  /// **'Popular in Doha'**
  String get popularInDoha;

  /// No description provided for @catAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get catAll;

  /// No description provided for @catSchools.
  ///
  /// In en, this message translates to:
  /// **'Schools'**
  String get catSchools;

  /// No description provided for @catNurseries.
  ///
  /// In en, this message translates to:
  /// **'Nurseries'**
  String get catNurseries;

  /// No description provided for @catActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get catActivities;

  /// No description provided for @catEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get catEntertainment;

  /// No description provided for @catTutoring.
  ///
  /// In en, this message translates to:
  /// **'Tutoring'**
  String get catTutoring;

  /// No description provided for @catMasterclasses.
  ///
  /// In en, this message translates to:
  /// **'Masterclasses'**
  String get catMasterclasses;

  /// No description provided for @catPartnerships.
  ///
  /// In en, this message translates to:
  /// **'Partners'**
  String get catPartnerships;

  /// No description provided for @distanceAway.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String distanceAway(String km);

  /// No description provided for @fromPrice.
  ///
  /// In en, this message translates to:
  /// **'from {price} QAR'**
  String fromPrice(String price);

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @maxDistance.
  ///
  /// In en, this message translates to:
  /// **'Max distance'**
  String get maxDistance;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get priceRange;

  /// No description provided for @ageGroup.
  ///
  /// In en, this message translates to:
  /// **'Age group'**
  String get ageGroup;

  /// No description provided for @anyAge.
  ///
  /// In en, this message translates to:
  /// **'Any age'**
  String get anyAge;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @sortDistance.
  ///
  /// In en, this message translates to:
  /// **'Nearest first'**
  String get sortDistance;

  /// No description provided for @sortRating.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get sortRating;

  /// No description provided for @sortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get sortPriceLow;

  /// No description provided for @sortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get sortPriceHigh;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewest;

  /// No description provided for @sortExperience.
  ///
  /// In en, this message translates to:
  /// **'Most experienced'**
  String get sortExperience;

  /// No description provided for @priceMin.
  ///
  /// In en, this message translates to:
  /// **'Min price (QAR)'**
  String get priceMin;

  /// No description provided for @priceMax.
  ///
  /// In en, this message translates to:
  /// **'Max price (QAR)'**
  String get priceMax;

  /// No description provided for @filterTrialOnly.
  ///
  /// In en, this message translates to:
  /// **'Offers a trial lesson'**
  String get filterTrialOnly;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @savedToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Saved to favorites'**
  String get savedToFavorites;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get noFavorites;

  /// No description provided for @noFavoritesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any listing to save it here'**
  String get noFavoritesHint;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResults;

  /// No description provided for @noResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters or search'**
  String get noResultsHint;

  /// No description provided for @viewOnMap.
  ///
  /// In en, this message translates to:
  /// **'View on map'**
  String get viewOnMap;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String reviews(int count);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Family-life directory for Doha'**
  String get aboutAppSubtitle;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @highlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get highlights;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get selectLanguage;

  /// No description provided for @resultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} results'**
  String resultsCount(int count);

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @kmUnit.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String kmUnit(String km);

  /// No description provided for @upToPrice.
  ///
  /// In en, this message translates to:
  /// **'up to {price} QAR'**
  String upToPrice(String price);

  /// No description provided for @monthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} months ago'**
  String monthsAgo(int count);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @subjectMath.
  ///
  /// In en, this message translates to:
  /// **'Math'**
  String get subjectMath;

  /// No description provided for @subjectArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get subjectArabic;

  /// No description provided for @subjectEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get subjectEnglish;

  /// No description provided for @subjectScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get subjectScience;

  /// No description provided for @subjectExamPrep.
  ///
  /// In en, this message translates to:
  /// **'Exam prep'**
  String get subjectExamPrep;

  /// No description provided for @formatOneOnOne.
  ///
  /// In en, this message translates to:
  /// **'1-on-1'**
  String get formatOneOnOne;

  /// No description provided for @formatSmallGroup.
  ///
  /// In en, this message translates to:
  /// **'Small group'**
  String get formatSmallGroup;

  /// No description provided for @formatOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get formatOnline;

  /// No description provided for @formatAtCentre.
  ///
  /// In en, this message translates to:
  /// **'At centre'**
  String get formatAtCentre;

  /// No description provided for @perHour.
  ///
  /// In en, this message translates to:
  /// **'{price} QAR/hr'**
  String perHour(String price);

  /// No description provided for @trialLesson.
  ///
  /// In en, this message translates to:
  /// **'Trial lesson'**
  String get trialLesson;

  /// No description provided for @yearsExperience.
  ///
  /// In en, this message translates to:
  /// **'{years} yrs experience'**
  String yearsExperience(int years);

  /// No description provided for @languagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languagesLabel;

  /// No description provided for @viewCentre.
  ///
  /// In en, this message translates to:
  /// **'View centre'**
  String get viewCentre;

  /// No description provided for @qualifications.
  ///
  /// In en, this message translates to:
  /// **'Qualifications'**
  String get qualifications;

  /// No description provided for @centre.
  ///
  /// In en, this message translates to:
  /// **'Centre'**
  String get centre;

  /// No description provided for @ourTutors.
  ///
  /// In en, this message translates to:
  /// **'Our tutors'**
  String get ourTutors;

  /// No description provided for @thisWeekend.
  ///
  /// In en, this message translates to:
  /// **'This weekend'**
  String get thisWeekend;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @seatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} seats left'**
  String seatsLeft(int count);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String durationMinutes(int min);

  /// No description provided for @withParent.
  ///
  /// In en, this message translates to:
  /// **'With parent'**
  String get withParent;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get dropOff;

  /// No description provided for @seriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count}-session course'**
  String seriesCount(int count);

  /// No description provided for @oneOffEvent.
  ///
  /// In en, this message translates to:
  /// **'One-off'**
  String get oneOffEvent;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @perSession.
  ///
  /// In en, this message translates to:
  /// **'{price} QAR / session'**
  String perSession(String price);

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, not all numbers, not a common password'**
  String get passwordRequirements;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @roleFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get roleFamily;

  /// No description provided for @roleProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get roleProvider;

  /// No description provided for @roleTutor.
  ///
  /// In en, this message translates to:
  /// **'Tutoring centre'**
  String get roleTutor;

  /// No description provided for @roleMasterclass.
  ///
  /// In en, this message translates to:
  /// **'Masterclass provider'**
  String get roleMasterclass;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountPrompt;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountPrompt;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @codeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}'**
  String codeSentTo(String email);

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @didntGetCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get the code?'**
  String get didntGetCode;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @codeResent.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent.'**
  String get codeResent;

  /// No description provided for @demoLoginHint.
  ///
  /// In en, this message translates to:
  /// **'Try the demo accounts: family@demo · tutor@demo · mc@demo (password: demo1234)'**
  String get demoLoginHint;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String signedInAs(String name);

  /// No description provided for @authSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get authSheetTitle;

  /// No description provided for @authSheetHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account to send your request.'**
  String get authSheetHint;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent — the provider will be in touch.'**
  String get requestSent;

  /// No description provided for @inquiryComposerTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a request'**
  String get inquiryComposerTitle;

  /// No description provided for @inquiryComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Tell the tutor a bit about yourself or the student, and what you\'re looking for.'**
  String get inquiryComposerHint;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequests;

  /// No description provided for @noRequestsYet.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get noRequestsYet;

  /// No description provided for @requestStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get requestStatusPending;

  /// No description provided for @requestStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get requestStatusAccepted;

  /// No description provided for @requestStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get requestStatusDeclined;

  /// No description provided for @requestStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get requestStatusCancelled;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @myListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get myListings;

  /// No description provided for @inquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get inquiries;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @providerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get providerSettings;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {name}'**
  String welcomeBack(String name);

  /// No description provided for @underReviewBanner.
  ///
  /// In en, this message translates to:
  /// **'Your account is under review — listings stay in draft until approved.'**
  String get underReviewBanner;

  /// No description provided for @metricActiveListings.
  ///
  /// In en, this message translates to:
  /// **'Active listings'**
  String get metricActiveListings;

  /// No description provided for @metricNewInquiries.
  ///
  /// In en, this message translates to:
  /// **'New inquiries'**
  String get metricNewInquiries;

  /// No description provided for @metricPendingCommission.
  ///
  /// In en, this message translates to:
  /// **'Pending commission'**
  String get metricPendingCommission;

  /// No description provided for @newListing.
  ///
  /// In en, this message translates to:
  /// **'New listing'**
  String get newListing;

  /// No description provided for @editListing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get editListing;

  /// No description provided for @submitForReview.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get submitForReview;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @draftCanOnlySubmitWhenVerified.
  ///
  /// In en, this message translates to:
  /// **'Verify your account to submit listings for review.'**
  String get draftCanOnlySubmitWhenVerified;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get statusPending;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @fieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get fieldSubtitle;

  /// No description provided for @fieldNeighborhood.
  ///
  /// In en, this message translates to:
  /// **'Neighborhood'**
  String get fieldNeighborhood;

  /// No description provided for @fieldOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get fieldOnline;

  /// No description provided for @fieldOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get fieldOffline;

  /// No description provided for @fieldUrl.
  ///
  /// In en, this message translates to:
  /// **'Meeting link'**
  String get fieldUrl;

  /// No description provided for @fieldPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (QAR, from)'**
  String get fieldPrice;

  /// No description provided for @fieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get fieldDescription;

  /// No description provided for @fieldHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get fieldHighlights;

  /// No description provided for @fieldImageUrl.
  ///
  /// In en, this message translates to:
  /// **'Image URL'**
  String get fieldImageUrl;

  /// No description provided for @fieldAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get fieldAddImage;

  /// No description provided for @fieldAddHighlight.
  ///
  /// In en, this message translates to:
  /// **'Add highlight'**
  String get fieldAddHighlight;

  /// No description provided for @noListingsYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any listings yet'**
  String get noListingsYet;

  /// No description provided for @createFirstListing.
  ///
  /// In en, this message translates to:
  /// **'Create your first listing'**
  String get createFirstListing;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @noInquiriesYet.
  ///
  /// In en, this message translates to:
  /// **'No inquiries yet'**
  String get noInquiriesYet;

  /// No description provided for @commissionApplies.
  ///
  /// In en, this message translates to:
  /// **'A {amount} QAR commission applies for this accepted student.'**
  String commissionApplies(int amount);

  /// No description provided for @contactRevealed.
  ///
  /// In en, this message translates to:
  /// **'{email} — get in touch directly.'**
  String contactRevealed(String email);

  /// No description provided for @acceptedStudents.
  ///
  /// In en, this message translates to:
  /// **'Accepted students'**
  String get acceptedStudents;

  /// No description provided for @pendingCommission.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingCommission;

  /// No description provided for @paidCommission.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidCommission;

  /// No description provided for @commissionListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Accepted student requests will appear here.'**
  String get commissionListEmpty;

  /// No description provided for @fillRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all required fields.'**
  String get fillRequiredFields;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get fieldRequired;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @switchToFamily.
  ///
  /// In en, this message translates to:
  /// **'Browse as family'**
  String get switchToFamily;

  /// No description provided for @switchToProvider.
  ///
  /// In en, this message translates to:
  /// **'Back to provider dashboard'**
  String get switchToProvider;

  /// No description provided for @switchToTutor.
  ///
  /// In en, this message translates to:
  /// **'Switch to Tutor dashboard'**
  String get switchToTutor;

  /// No description provided for @switchToMasterclass.
  ///
  /// In en, this message translates to:
  /// **'Switch to Provider dashboard'**
  String get switchToMasterclass;

  /// No description provided for @genericLoadError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get genericLoadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @listingNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available'**
  String get listingNoLongerAvailable;

  /// No description provided for @providerUnverifiedBanner.
  ///
  /// In en, this message translates to:
  /// **'Your account is awaiting verification. Listings will stay in DRAFT until an admin approves your account.'**
  String get providerUnverifiedBanner;

  /// No description provided for @providerEarningsBillingPending.
  ///
  /// In en, this message translates to:
  /// **'Billing is not yet active. Commission statements and payouts will appear here once billing ships.'**
  String get providerEarningsBillingPending;

  /// No description provided for @providerProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get providerProfileSaved;

  /// No description provided for @providerMarkContacted.
  ///
  /// In en, this message translates to:
  /// **'Mark contacted'**
  String get providerMarkContacted;

  /// No description provided for @providerComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get providerComplete;

  /// No description provided for @providerContactNotRevealed.
  ///
  /// In en, this message translates to:
  /// **'Contact details unlocked after acceptance'**
  String get providerContactNotRevealed;

  /// No description provided for @providerContactRevealed.
  ///
  /// In en, this message translates to:
  /// **'Contact revealed'**
  String get providerContactRevealed;

  /// No description provided for @providerSubscribers.
  ///
  /// In en, this message translates to:
  /// **'Subscribers'**
  String get providerSubscribers;

  /// No description provided for @providerNoSubscribers.
  ///
  /// In en, this message translates to:
  /// **'No subscribers yet'**
  String get providerNoSubscribers;

  /// No description provided for @listingSubmittedForReview.
  ///
  /// In en, this message translates to:
  /// **'Listing submitted for review'**
  String get listingSubmittedForReview;

  /// No description provided for @statusContacted.
  ///
  /// In en, this message translates to:
  /// **'Contacted'**
  String get statusContacted;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio (optional)'**
  String get bio;

  /// No description provided for @subjects.
  ///
  /// In en, this message translates to:
  /// **'Subjects'**
  String get subjects;

  /// No description provided for @hourlyRate.
  ///
  /// In en, this message translates to:
  /// **'Price per hour (QAR)'**
  String get hourlyRate;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @citySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Start typing a city…'**
  String get citySearchHint;

  /// No description provided for @cityNoResults.
  ///
  /// In en, this message translates to:
  /// **'No cities found'**
  String get cityNoResults;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get availability;

  /// No description provided for @profileFormats.
  ///
  /// In en, this message translates to:
  /// **'Teaching formats'**
  String get profileFormats;

  /// No description provided for @profileAgeGroups.
  ///
  /// In en, this message translates to:
  /// **'Age groups'**
  String get profileAgeGroups;

  /// No description provided for @profileLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get profileLanguages;

  /// No description provided for @profileYearsExperience.
  ///
  /// In en, this message translates to:
  /// **'Years of experience'**
  String get profileYearsExperience;

  /// No description provided for @profileCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials (optional)'**
  String get profileCredentials;

  /// No description provided for @profileAvatar.
  ///
  /// In en, this message translates to:
  /// **'Profile photo (optional)'**
  String get profileAvatar;

  /// No description provided for @profileTrialAvailable.
  ///
  /// In en, this message translates to:
  /// **'Offer trial lesson'**
  String get profileTrialAvailable;

  /// No description provided for @profileSubmittedForReview.
  ///
  /// In en, this message translates to:
  /// **'Profile submitted for review'**
  String get profileSubmittedForReview;

  /// No description provided for @suggestService.
  ///
  /// In en, this message translates to:
  /// **'Suggest a service'**
  String get suggestService;

  /// No description provided for @suggestServiceHint.
  ///
  /// In en, this message translates to:
  /// **'Missing something in Doha? Let us know what you\'d love to see.'**
  String get suggestServiceHint;

  /// No description provided for @suggestionCategory.
  ///
  /// In en, this message translates to:
  /// **'Category (optional)'**
  String get suggestionCategory;

  /// No description provided for @suggestionCategoryAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get suggestionCategoryAny;

  /// No description provided for @suggestionNeighborhood.
  ///
  /// In en, this message translates to:
  /// **'Neighborhood (optional)'**
  String get suggestionNeighborhood;

  /// No description provided for @suggestionMessage.
  ///
  /// In en, this message translates to:
  /// **'Your suggestion'**
  String get suggestionMessage;

  /// No description provided for @suggestionMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Describe what you\'d love to find near you…'**
  String get suggestionMessageHint;

  /// No description provided for @suggestionSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get suggestionSubmit;

  /// No description provided for @suggestionSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your suggestion has been submitted.'**
  String get suggestionSubmitted;

  /// No description provided for @mySuggestions.
  ///
  /// In en, this message translates to:
  /// **'My suggestions'**
  String get mySuggestions;

  /// No description provided for @suggestionStatusNew.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get suggestionStatusNew;

  /// No description provided for @suggestionStatusReviewed.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get suggestionStatusReviewed;

  /// No description provided for @suggestionStatusActedOn.
  ///
  /// In en, this message translates to:
  /// **'Acted on'**
  String get suggestionStatusActedOn;

  /// No description provided for @suggestionStatusDismissed.
  ///
  /// In en, this message translates to:
  /// **'Dismissed'**
  String get suggestionStatusDismissed;

  /// No description provided for @rateLimited.
  ///
  /// In en, this message translates to:
  /// **'Rate limited. Please try again shortly.'**
  String get rateLimited;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @addCustomSubject.
  ///
  /// In en, this message translates to:
  /// **'Add custom subject'**
  String get addCustomSubject;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @photoFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get photoFromGallery;

  /// No description provided for @photoFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get photoFromCamera;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get writeReview;

  /// No description provided for @rateThisTutor.
  ///
  /// In en, this message translates to:
  /// **'Rate this tutor'**
  String get rateThisTutor;

  /// No description provided for @editReview.
  ///
  /// In en, this message translates to:
  /// **'Edit review'**
  String get editReview;

  /// No description provided for @deleteReview.
  ///
  /// In en, this message translates to:
  /// **'Delete review'**
  String get deleteReview;

  /// No description provided for @deleteReviewConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this review?'**
  String get deleteReviewConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted'**
  String get reviewSubmitted;

  /// No description provided for @reviewUpdated.
  ///
  /// In en, this message translates to:
  /// **'Review updated'**
  String get reviewUpdated;

  /// No description provided for @reviewDeleted.
  ///
  /// In en, this message translates to:
  /// **'Review deleted'**
  String get reviewDeleted;

  /// No description provided for @reportReview.
  ///
  /// In en, this message translates to:
  /// **'Report review'**
  String get reportReview;

  /// No description provided for @reviewReported.
  ///
  /// In en, this message translates to:
  /// **'Thanks — we\'ll review this within 24 hours.'**
  String get reviewReported;

  /// No description provided for @shareExperience.
  ///
  /// In en, this message translates to:
  /// **'Share your experience…'**
  String get shareExperience;

  /// No description provided for @submitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get submitting;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get updating;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @tutorAccountUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Your tutor account is being reviewed. We\'ll notify you once it\'s approved.'**
  String get tutorAccountUnderReview;

  /// No description provided for @fillTutorProfile.
  ///
  /// In en, this message translates to:
  /// **'Fill in your tutor profile to get started as a tutor.'**
  String get fillTutorProfile;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @requestMasterclassProvider.
  ///
  /// In en, this message translates to:
  /// **'Request to become a masterclass provider'**
  String get requestMasterclassProvider;

  /// No description provided for @continueWithCv.
  ///
  /// In en, this message translates to:
  /// **'Continue to CV submission'**
  String get continueWithCv;

  /// No description provided for @submitCv.
  ///
  /// In en, this message translates to:
  /// **'Submit your CV'**
  String get submitCv;

  /// No description provided for @masterclassCvTitle.
  ///
  /// In en, this message translates to:
  /// **'Include your CV with your application'**
  String get masterclassCvTitle;

  /// No description provided for @masterclassCvInstructions.
  ///
  /// In en, this message translates to:
  /// **'A CV is required to apply as a masterclass provider. Upload one PDF file; other file formats are not accepted.'**
  String get masterclassCvInstructions;

  /// No description provided for @choosePdfCv.
  ///
  /// In en, this message translates to:
  /// **'Choose CV (PDF only)'**
  String get choosePdfCv;

  /// No description provided for @cvRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select your CV in PDF format.'**
  String get cvRequired;

  /// No description provided for @cvPdfOnly.
  ///
  /// In en, this message translates to:
  /// **'Only PDF files are accepted.'**
  String get cvPdfOnly;

  /// No description provided for @submitApplication.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get submitApplication;

  /// No description provided for @masterclassRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Your request has been submitted. We\'ll review it shortly.'**
  String get masterclassRequestSent;

  /// No description provided for @masterclassAccountUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Your masterclass provider request is being reviewed.'**
  String get masterclassAccountUnderReview;

  /// No description provided for @becomeTutor.
  ///
  /// In en, this message translates to:
  /// **'Become a tutor'**
  String get becomeTutor;

  /// No description provided for @becomeMasterclassProvider.
  ///
  /// In en, this message translates to:
  /// **'Become a masterclass provider'**
  String get becomeMasterclassProvider;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @verificationRejected.
  ///
  /// In en, this message translates to:
  /// **'Your application wasn\'t approved'**
  String get verificationRejected;

  /// No description provided for @verificationRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get verificationRejectedReason;

  /// No description provided for @requestAgain.
  ///
  /// In en, this message translates to:
  /// **'Request again'**
  String get requestAgain;

  /// No description provided for @editAndResubmit.
  ///
  /// In en, this message translates to:
  /// **'Edit & resubmit'**
  String get editAndResubmit;

  /// No description provided for @resubmitTutorProfile.
  ///
  /// In en, this message translates to:
  /// **'Update your profile and resubmit it for review.'**
  String get resubmitTutorProfile;

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get cancelRequest;

  /// No description provided for @cancelRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel request?'**
  String get cancelRequestTitle;

  /// No description provided for @cancelRequestMessage.
  ///
  /// In en, this message translates to:
  /// **'This withdraws your verification request. You can submit a new one later.'**
  String get cancelRequestMessage;

  /// No description provided for @cancelRequestConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get cancelRequestConfirm;

  /// No description provided for @keepRequest.
  ///
  /// In en, this message translates to:
  /// **'Keep request'**
  String get keepRequest;

  /// No description provided for @requestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your request has been cancelled.'**
  String get requestCancelled;

  /// No description provided for @myRequestsTabListings.
  ///
  /// In en, this message translates to:
  /// **'Enrollments'**
  String get myRequestsTabListings;

  /// No description provided for @myRequestsTabTutors.
  ///
  /// In en, this message translates to:
  /// **'Tutors'**
  String get myRequestsTabTutors;

  /// No description provided for @enroll.
  ///
  /// In en, this message translates to:
  /// **'Enroll'**
  String get enroll;

  /// No description provided for @enrolled.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get enrolled;

  /// No description provided for @enrollmentSubmitted.
  ///
  /// In en, this message translates to:
  /// **'You\'re enrolled — the provider will be in touch.'**
  String get enrollmentSubmitted;

  /// No description provided for @enrollmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your enrollment has been cancelled.'**
  String get enrollmentCancelled;

  /// No description provided for @cancelEnrollment.
  ///
  /// In en, this message translates to:
  /// **'Cancel enrollment'**
  String get cancelEnrollment;

  /// No description provided for @keepEnrollment.
  ///
  /// In en, this message translates to:
  /// **'Keep enrollment'**
  String get keepEnrollment;

  /// No description provided for @noEnrollmentsYet.
  ///
  /// In en, this message translates to:
  /// **'No enrollments yet'**
  String get noEnrollmentsYet;

  /// No description provided for @cancelListingEnrollmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel enrollment?'**
  String get cancelListingEnrollmentTitle;

  /// No description provided for @cancelListingEnrollmentMessage.
  ///
  /// In en, this message translates to:
  /// **'This withdraws your enrollment for this listing. You can enroll again later.'**
  String get cancelListingEnrollmentMessage;

  /// No description provided for @clients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get clients;

  /// No description provided for @viewClients.
  ///
  /// In en, this message translates to:
  /// **'View clients'**
  String get viewClients;

  /// No description provided for @noClientsYet.
  ///
  /// In en, this message translates to:
  /// **'No clients yet'**
  String get noClientsYet;

  /// No description provided for @clientStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Status updated.'**
  String get clientStatusUpdated;

  /// No description provided for @acceptEnrollmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept enrollment'**
  String get acceptEnrollmentTitle;

  /// No description provided for @rejectEnrollmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject enrollment'**
  String get rejectEnrollmentTitle;

  /// No description provided for @commentOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note for the family (optional).'**
  String get commentOptionalHint;

  /// No description provided for @commentRequiredHint.
  ///
  /// In en, this message translates to:
  /// **'Let the family know why — a note is required to reject.'**
  String get commentRequiredHint;

  /// No description provided for @commentHint.
  ///
  /// In en, this message translates to:
  /// **'Write a note…'**
  String get commentHint;

  /// No description provided for @inquire.
  ///
  /// In en, this message translates to:
  /// **'Inquire'**
  String get inquire;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @cancelInquiry.
  ///
  /// In en, this message translates to:
  /// **'Cancel inquiry'**
  String get cancelInquiry;

  /// No description provided for @cancelInquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel inquiry?'**
  String get cancelInquiryTitle;

  /// No description provided for @cancelInquiryMessage.
  ///
  /// In en, this message translates to:
  /// **'This withdraws your inquiry to this tutor. You can send a new one later.'**
  String get cancelInquiryMessage;

  /// No description provided for @keepInquiry.
  ///
  /// In en, this message translates to:
  /// **'Keep inquiry'**
  String get keepInquiry;

  /// No description provided for @inquiryCancelled.
  ///
  /// In en, this message translates to:
  /// **'Your inquiry has been cancelled.'**
  String get inquiryCancelled;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @directionsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open a map app'**
  String get directionsError;

  /// No description provided for @credentialsHint.
  ///
  /// In en, this message translates to:
  /// **'Degrees & Certificates'**
  String get credentialsHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we’ll send you a 6-digit password reset code.'**
  String get forgotPasswordHint;

  /// No description provided for @sendResetCode.
  ///
  /// In en, this message translates to:
  /// **'Send reset code'**
  String get sendResetCode;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordResetSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset. You can now sign in.'**
  String get passwordResetSuccessful;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @fieldRegistrationUrl.
  ///
  /// In en, this message translates to:
  /// **'Registration link'**
  String get fieldRegistrationUrl;

  /// No description provided for @fieldRegistrationUrlOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — users will open this link to register'**
  String get fieldRegistrationUrlOptional;

  /// No description provided for @invalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid URL'**
  String get invalidUrl;

  /// No description provided for @registerForMasterclass.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerForMasterclass;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @passwordChangedSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Please sign in again.'**
  String get passwordChangedSignInAgain;

  /// No description provided for @joinMeeting.
  ///
  /// In en, this message translates to:
  /// **'Join meeting'**
  String get joinMeeting;

  /// No description provided for @meetingLinkError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the meeting link'**
  String get meetingLinkError;

  /// No description provided for @eventScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Masterclass schedule'**
  String get eventScheduleTitle;

  /// No description provided for @eventTypePrompt.
  ///
  /// In en, this message translates to:
  /// **'Is this a one-time event or an ongoing masterclass?'**
  String get eventTypePrompt;

  /// No description provided for @eventOneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time event'**
  String get eventOneTime;

  /// No description provided for @eventOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get eventOngoing;

  /// No description provided for @eventTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose an event type'**
  String get eventTypeRequired;

  /// No description provided for @oneTimeEventWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a one-time event?'**
  String get oneTimeEventWarningTitle;

  /// No description provided for @oneTimeEventWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'One hour after its scheduled start, this masterclass will no longer be shown publicly and will return to Draft.'**
  String get oneTimeEventWarningMessage;

  /// No description provided for @chooseEventDateTime.
  ///
  /// In en, this message translates to:
  /// **'Choose date and time'**
  String get chooseEventDateTime;

  /// No description provided for @futureEventDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a date and time in the future'**
  String get futureEventDateRequired;

  /// No description provided for @pauseProfile.
  ///
  /// In en, this message translates to:
  /// **'Stop tutoring'**
  String get pauseProfile;

  /// No description provided for @activateProfile.
  ///
  /// In en, this message translates to:
  /// **'Start tutoring'**
  String get activateProfile;

  /// No description provided for @activateAlert.
  ///
  /// In en, this message translates to:
  /// **'Activate Profile?'**
  String get activateAlert;

  /// No description provided for @activateAlertLong.
  ///
  /// In en, this message translates to:
  /// **'Your profile will be visible to clients and you will start recieving new inquiries.'**
  String get activateAlertLong;

  /// No description provided for @pauseAlert.
  ///
  /// In en, this message translates to:
  /// **'Pause Teaching?'**
  String get pauseAlert;

  /// No description provided for @pauseAlertLong.
  ///
  /// In en, this message translates to:
  /// **'Your profile will no longer appear to clients and you will not receive new inquiries.'**
  String get pauseAlertLong;

  /// No description provided for @profileActivated.
  ///
  /// In en, this message translates to:
  /// **'Your tutor profile has been activated.'**
  String get profileActivated;

  /// No description provided for @profilePaused.
  ///
  /// In en, this message translates to:
  /// **'Your tutor profile has been paused.'**
  String get profilePaused;

  /// No description provided for @linkedinUrl.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn profile URL'**
  String get linkedinUrl;

  /// No description provided for @linkedinUrlOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — https://www.linkedin.com/in/your-profile'**
  String get linkedinUrlOptional;

  /// No description provided for @invalidLinkedinUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid LinkedIn profile URL.'**
  String get invalidLinkedinUrl;

  /// No description provided for @viewLinkedinProfile.
  ///
  /// In en, this message translates to:
  /// **'View LinkedIn profile'**
  String get viewLinkedinProfile;

  /// No description provided for @linkedinOpenError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the LinkedIn profile.'**
  String get linkedinOpenError;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact information'**
  String get contactInformation;

  /// No description provided for @contactInformationOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional — add up to 20 ways for users to contact you'**
  String get contactInformationOptional;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @websitesAndSocialNetworks.
  ///
  /// In en, this message translates to:
  /// **'Websites and social networks'**
  String get websitesAndSocialNetworks;

  /// No description provided for @contactType.
  ///
  /// In en, this message translates to:
  /// **'Contact type'**
  String get contactType;

  /// No description provided for @contactValue.
  ///
  /// In en, this message translates to:
  /// **'Contact details or link'**
  String get contactValue;

  /// No description provided for @contactLabel.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get contactLabel;

  /// No description provided for @contactLabelHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Reception'**
  String get contactLabelHint;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get addContact;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactPhone;

  /// No description provided for @contactWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get contactWebsite;

  /// No description provided for @contactWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactWhatsApp;

  /// No description provided for @contactInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get contactInstagram;

  /// No description provided for @contactTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get contactTelegram;

  /// No description provided for @contactInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get contactInvalidPhone;

  /// No description provided for @contactOpenError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open this contact'**
  String get contactOpenError;

  /// No description provided for @duplicateContact.
  ///
  /// In en, this message translates to:
  /// **'The same contact cannot be added more than once'**
  String get duplicateContact;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and personal information. This action cannot be undone.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password to confirm'**
  String get deleteAccountPasswordHint;

  /// No description provided for @deleteAccountPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get deleteAccountPasswordRequired;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete'**
  String get deleteAccountConfirm;

  /// No description provided for @homeLocation.
  ///
  /// In en, this message translates to:
  /// **'Home location'**
  String get homeLocation;

  /// No description provided for @homeLocationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose where distance from home is measured'**
  String get homeLocationSubtitle;

  /// No description provided for @setHomeLocation.
  ///
  /// In en, this message translates to:
  /// **'Set home location'**
  String get setHomeLocation;

  /// No description provided for @changeHomeLocation.
  ///
  /// In en, this message translates to:
  /// **'Change home location'**
  String get changeHomeLocation;

  /// No description provided for @tapMapToSelectHome.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to select your home location.'**
  String get tapMapToSelectHome;

  /// No description provided for @useCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get useCurrentLocation;

  /// No description provided for @saveHomeLocation.
  ///
  /// In en, this message translates to:
  /// **'Save home location'**
  String get saveHomeLocation;

  /// No description provided for @homeLocationSaved.
  ///
  /// In en, this message translates to:
  /// **'Home location saved.'**
  String get homeLocationSaved;

  /// No description provided for @distanceFrom.
  ///
  /// In en, this message translates to:
  /// **'Calculate distance from'**
  String get distanceFrom;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @homeLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Set a home location before using distance from home.'**
  String get homeLocationRequired;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied.'**
  String get locationPermissionDenied;

  /// No description provided for @locationServicesDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled.'**
  String get locationServicesDisabled;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your current location could not be determined.'**
  String get locationUnavailable;

  /// No description provided for @providerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Provider dashboard'**
  String get providerDashboard;

  /// No description provided for @regularListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get regularListings;

  /// No description provided for @noRegularListingsYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t own any listings yet'**
  String get noRegularListingsYet;

  /// No description provided for @noMasterclassesYet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any masterclasses yet'**
  String get noMasterclassesYet;

  /// No description provided for @claimListing.
  ///
  /// In en, this message translates to:
  /// **'Claim a listing'**
  String get claimListing;

  /// No description provided for @requestOwnership.
  ///
  /// In en, this message translates to:
  /// **'Request ownership'**
  String get requestOwnership;

  /// No description provided for @ownershipRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Ownership request sent for review.'**
  String get ownershipRequestSent;

  /// No description provided for @createMasterclass.
  ///
  /// In en, this message translates to:
  /// **'Create masterclass'**
  String get createMasterclass;

  /// No description provided for @listingEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get listingEvents;

  /// No description provided for @createListingEvent.
  ///
  /// In en, this message translates to:
  /// **'Create event'**
  String get createListingEvent;

  /// No description provided for @publishListingEvent.
  ///
  /// In en, this message translates to:
  /// **'Publish event'**
  String get publishListingEvent;

  /// No description provided for @eventPublishNotice.
  ///
  /// In en, this message translates to:
  /// **'Publishing makes this event public immediately. Unfinished forms are saved on this device.'**
  String get eventPublishNotice;

  /// No description provided for @eventTitle.
  ///
  /// In en, this message translates to:
  /// **'Event title'**
  String get eventTitle;

  /// No description provided for @eventDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get eventDescription;

  /// No description provided for @eventStart.
  ///
  /// In en, this message translates to:
  /// **'Start date and time'**
  String get eventStart;

  /// No description provided for @eventEnd.
  ///
  /// In en, this message translates to:
  /// **'End date and time (optional)'**
  String get eventEnd;

  /// No description provided for @eventLocation.
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get eventLocation;

  /// No description provided for @eventRegistrationUrl.
  ///
  /// In en, this message translates to:
  /// **'Registration URL (optional)'**
  String get eventRegistrationUrl;

  /// No description provided for @eventRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get eventRegister;

  /// No description provided for @eventRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get eventRequired;

  /// No description provided for @eventEndInvalid.
  ///
  /// In en, this message translates to:
  /// **'End must be later than start.'**
  String get eventEndInvalid;

  /// No description provided for @eventNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events yet.'**
  String get eventNoEvents;

  /// No description provided for @eventViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all events'**
  String get eventViewAll;

  /// No description provided for @eventLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get eventLoadMore;

  /// No description provided for @eventPublished.
  ///
  /// In en, this message translates to:
  /// **'Event published.'**
  String get eventPublished;

  /// No description provided for @eventPublishFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not publish. Please try again.'**
  String get eventPublishFailed;

  /// No description provided for @eventUncertain.
  ///
  /// In en, this message translates to:
  /// **'The connection failed. Check the refreshed events before retrying: your event may already be published.'**
  String get eventUncertain;

  /// No description provided for @eventAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to publish events for this listing.'**
  String get eventAccessDenied;

  /// No description provided for @eventSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again to publish events.'**
  String get eventSignIn;

  /// No description provided for @eventLocalTime.
  ///
  /// In en, this message translates to:
  /// **'Dates and times use your device’s local timezone.'**
  String get eventLocalTime;

  /// No description provided for @eventClearEnd.
  ///
  /// In en, this message translates to:
  /// **'Remove end time'**
  String get eventClearEnd;

  /// No description provided for @followProvider.
  ///
  /// In en, this message translates to:
  /// **'Follow provider'**
  String get followProvider;

  /// No description provided for @unfollowProvider.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollowProvider;

  /// No description provided for @followedProviders.
  ///
  /// In en, this message translates to:
  /// **'Followed providers'**
  String get followedProviders;

  /// No description provided for @noFollowedProviders.
  ///
  /// In en, this message translates to:
  /// **'You are not following any providers yet.'**
  String get noFollowedProviders;

  /// No description provided for @followUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Could not update your subscription. Please try again.'**
  String get followUpdateError;

  /// No description provided for @ownershipRequests.
  ///
  /// In en, this message translates to:
  /// **'Ownership requests'**
  String get ownershipRequests;

  /// No description provided for @noOwnershipRequests.
  ///
  /// In en, this message translates to:
  /// **'No ownership requests yet'**
  String get noOwnershipRequests;

  /// No description provided for @ownershipReviewNote.
  ///
  /// In en, this message translates to:
  /// **'Review note: {comment}'**
  String ownershipReviewNote(String comment);

  /// No description provided for @cancelOwnershipRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get cancelOwnershipRequest;

  /// No description provided for @ownershipStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get ownershipStatusPending;

  /// No description provided for @ownershipStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get ownershipStatusApproved;

  /// No description provided for @ownershipStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get ownershipStatusRejected;

  /// No description provided for @ownershipStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ownershipStatusCancelled;

  /// No description provided for @ownershipRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get ownershipRequested;

  /// No description provided for @searchListingsToClaim.
  ///
  /// In en, this message translates to:
  /// **'Search listings by name'**
  String get searchListingsToClaim;

  /// No description provided for @listingTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get listingTags;

  /// No description provided for @listingTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Separate tags with commas'**
  String get listingTagsHint;

  /// No description provided for @unpublishListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Take this listing offline?'**
  String get unpublishListingTitle;

  /// No description provided for @unpublishListingBody.
  ///
  /// In en, this message translates to:
  /// **'This listing is live. Saving changes removes it from the directory until it is approved again.'**
  String get unpublishListingBody;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link. Please try again.'**
  String get linkOpenFailed;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'See how we handle your personal data:'**
  String get privacyNotice;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @termsAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms of Use. Sabil Life has zero tolerance for objectionable content and abusive users.'**
  String get termsAgree;

  /// No description provided for @termsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Terms of Use to continue.'**
  String get termsRequired;

  /// No description provided for @reportReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get reportReasonTitle;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive or hateful'**
  String get reportReasonOffensive;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonSexual.
  ///
  /// In en, this message translates to:
  /// **'Sexual content'**
  String get reportReasonSexual;

  /// No description provided for @reportReasonFalse.
  ///
  /// In en, this message translates to:
  /// **'False information'**
  String get reportReasonFalse;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportReasonOther;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block {name}'**
  String blockUser(String name);

  /// No description provided for @blockUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'You won\'t see anything this user publishes anymore, including listings, events and reviews. Our team will be notified. You can unblock them in Settings.'**
  String get blockUserConfirm;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @userBlocked.
  ///
  /// In en, this message translates to:
  /// **'User blocked.'**
  String get userBlocked;

  /// No description provided for @reportListing.
  ///
  /// In en, this message translates to:
  /// **'Report listing'**
  String get reportListing;

  /// No description provided for @reportEvent.
  ///
  /// In en, this message translates to:
  /// **'Report event'**
  String get reportEvent;

  /// No description provided for @reportProfile.
  ///
  /// In en, this message translates to:
  /// **'Report profile'**
  String get reportProfile;

  /// No description provided for @blockProvider.
  ///
  /// In en, this message translates to:
  /// **'Block provider'**
  String get blockProvider;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @blockedUsers.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get blockedUsers;

  /// No description provided for @noBlockedUsers.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked anyone.'**
  String get noBlockedUsers;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @userUnblocked.
  ///
  /// In en, this message translates to:
  /// **'User unblocked.'**
  String get userUnblocked;

  /// No description provided for @sessionEnded.
  ///
  /// In en, this message translates to:
  /// **'You have been signed out. Please sign in again.'**
  String get sessionEnded;

  /// No description provided for @textNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This text contains language that isn\'t allowed.'**
  String get textNotAllowed;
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
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
