// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Sabil Life';

  @override
  String get navHome => 'Home';

  @override
  String get navMap => 'Map';

  @override
  String get navFavorites => 'Saved';

  @override
  String get navSettings => 'Settings';

  @override
  String get searchHint => 'Search schools, activities…';

  @override
  String get searchTutorsHint => 'Search tutors, subjects…';

  @override
  String get nearYou => 'Near you';

  @override
  String get featured => 'Featured';

  @override
  String get popularInDoha => 'Popular in Doha';

  @override
  String get catAll => 'All';

  @override
  String get catSchools => 'Schools';

  @override
  String get catNurseries => 'Nurseries';

  @override
  String get catActivities => 'Activities';

  @override
  String get catEntertainment => 'Entertainment';

  @override
  String get catTutoring => 'Tutoring';

  @override
  String get catMasterclasses => 'Masterclasses';

  @override
  String get catPartnerships => 'Partners';

  @override
  String distanceAway(String km) {
    return '$km km away';
  }

  @override
  String fromPrice(String price) {
    return 'from $price QAR';
  }

  @override
  String get free => 'Free';

  @override
  String get filters => 'Filters';

  @override
  String get sort => 'Sort';

  @override
  String get maxDistance => 'Max distance';

  @override
  String get priceRange => 'Price range';

  @override
  String get ageGroup => 'Age group';

  @override
  String get anyAge => 'Any age';

  @override
  String get apply => 'Apply';

  @override
  String get reset => 'Reset';

  @override
  String get sortDistance => 'Nearest first';

  @override
  String get sortRating => 'Top rated';

  @override
  String get sortPriceLow => 'Price: low to high';

  @override
  String get sortPriceHigh => 'Price: high to low';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortExperience => 'Most experienced';

  @override
  String get priceMin => 'Min price (QAR)';

  @override
  String get priceMax => 'Max price (QAR)';

  @override
  String get filterTrialOnly => 'Offers a trial lesson';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get savedToFavorites => 'Saved to favorites';

  @override
  String get noFavorites => 'Nothing saved yet';

  @override
  String get noFavoritesHint => 'Tap the heart on any listing to save it here';

  @override
  String get noResults => 'No results';

  @override
  String get noResultsHint => 'Try adjusting your filters or search';

  @override
  String get viewOnMap => 'View on map';

  @override
  String reviews(int count) {
    return '$count reviews';
  }

  @override
  String get about => 'About';

  @override
  String get aboutAppSubtitle => 'Family-life directory for Doha';

  @override
  String get details => 'Details';

  @override
  String get highlights => 'Highlights';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String resultsCount(int count) {
    return '$count results';
  }

  @override
  String get seeAll => 'See all';

  @override
  String kmUnit(String km) {
    return '$km km';
  }

  @override
  String upToPrice(String price) {
    return 'up to $price QAR';
  }

  @override
  String monthsAgo(int count) {
    return '$count months ago';
  }

  @override
  String get share => 'Share';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get version => 'Version';

  @override
  String get subjectMath => 'Math';

  @override
  String get subjectArabic => 'Arabic';

  @override
  String get subjectEnglish => 'English';

  @override
  String get subjectScience => 'Science';

  @override
  String get subjectExamPrep => 'Exam prep';

  @override
  String get formatOneOnOne => '1-on-1';

  @override
  String get formatSmallGroup => 'Small group';

  @override
  String get formatOnline => 'Online';

  @override
  String get formatAtCentre => 'At centre';

  @override
  String perHour(String price) {
    return '$price QAR/hr';
  }

  @override
  String get trialLesson => 'Trial lesson';

  @override
  String yearsExperience(int years) {
    return '$years yrs experience';
  }

  @override
  String get languagesLabel => 'Languages';

  @override
  String get viewCentre => 'View centre';

  @override
  String get qualifications => 'Qualifications';

  @override
  String get centre => 'Centre';

  @override
  String get ourTutors => 'Our tutors';

  @override
  String get thisWeekend => 'This weekend';

  @override
  String get nextWeek => 'Next week';

  @override
  String get later => 'Later';

  @override
  String seatsLeft(int count) {
    return '$count seats left';
  }

  @override
  String durationMinutes(int min) {
    return '$min min';
  }

  @override
  String get withParent => 'With parent';

  @override
  String get dropOff => 'Drop-off';

  @override
  String seriesCount(int count) {
    return '$count-session course';
  }

  @override
  String get oneOffEvent => 'One-off';

  @override
  String get pickDate => 'Pick a date';

  @override
  String perSession(String price) {
    return '$price QAR / session';
  }

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get createAccount => 'Create account';

  @override
  String get register => 'Register';

  @override
  String get login => 'Log in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordRequirements =>
      'At least 8 characters, not all numbers, not a common password';

  @override
  String get passwordTooShort => 'Password must be at least 8 characters';

  @override
  String get emailInvalid => 'Enter a valid email address';

  @override
  String get fullName => 'Full name';

  @override
  String get roleFamily => 'Family';

  @override
  String get roleProvider => 'Provider';

  @override
  String get roleTutor => 'Tutoring centre';

  @override
  String get roleMasterclass => 'Masterclass provider';

  @override
  String get noAccountPrompt => 'No account yet?';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get continueLabel => 'Continue';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String codeSentTo(String email) {
    return 'We sent a 6-digit code to $email';
  }

  @override
  String get verificationCode => 'Verification code';

  @override
  String get verify => 'Verify';

  @override
  String get didntGetCode => 'Didn\'t get the code?';

  @override
  String get resendCode => 'Resend code';

  @override
  String get codeResent => 'A new code has been sent.';

  @override
  String get demoLoginHint =>
      'Try the demo accounts: family@demo · tutor@demo · mc@demo (password: demo1234)';

  @override
  String signedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get authSheetTitle => 'Sign in to continue';

  @override
  String get authSheetHint =>
      'Sign in or create an account to send your request.';

  @override
  String get request => 'Request';

  @override
  String get requestSent => 'Request sent — the provider will be in touch.';

  @override
  String get inquiryComposerTitle => 'Send a request';

  @override
  String get inquiryComposerHint =>
      'Tell the tutor a bit about yourself or the student, and what you\'re looking for.';

  @override
  String get send => 'Send';

  @override
  String get myRequests => 'My requests';

  @override
  String get noRequestsYet => 'No requests yet';

  @override
  String get requestStatusPending => 'Pending';

  @override
  String get requestStatusAccepted => 'Accepted';

  @override
  String get requestStatusDeclined => 'Declined';

  @override
  String get requestStatusCancelled => 'Cancelled';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get myListings => 'Listings';

  @override
  String get inquiries => 'Inquiries';

  @override
  String get earnings => 'Earnings';

  @override
  String get providerSettings => 'Settings';

  @override
  String welcomeBack(String name) {
    return 'Welcome back, $name';
  }

  @override
  String get underReviewBanner =>
      'Your account is under review — listings stay in draft until approved.';

  @override
  String get metricActiveListings => 'Active listings';

  @override
  String get metricNewInquiries => 'New inquiries';

  @override
  String get metricPendingCommission => 'Pending commission';

  @override
  String get newListing => 'New listing';

  @override
  String get editListing => 'Edit listing';

  @override
  String get submitForReview => 'Submit for review';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get draftCanOnlySubmitWhenVerified =>
      'Verify your account to submit listings for review.';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusPending => 'Pending review';

  @override
  String get statusActive => 'Active';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldSubtitle => 'Subtitle';

  @override
  String get fieldNeighborhood => 'Neighborhood';

  @override
  String get fieldOnline => 'Online';

  @override
  String get fieldOffline => 'Offline';

  @override
  String get fieldUrl => 'Meeting link';

  @override
  String get fieldPrice => 'Price (QAR, from)';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldHighlights => 'Highlights';

  @override
  String get fieldImageUrl => 'Image URL';

  @override
  String get fieldAddImage => 'Add image';

  @override
  String get fieldAddHighlight => 'Add highlight';

  @override
  String get noListingsYet => 'You haven\'t created any listings yet';

  @override
  String get createFirstListing => 'Create your first listing';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get noInquiriesYet => 'No inquiries yet';

  @override
  String commissionApplies(int amount) {
    return 'A $amount QAR commission applies for this accepted student.';
  }

  @override
  String contactRevealed(String email) {
    return '$email — get in touch directly.';
  }

  @override
  String get acceptedStudents => 'Accepted students';

  @override
  String get pendingCommission => 'Pending';

  @override
  String get paidCommission => 'Paid';

  @override
  String get commissionListEmpty =>
      'Accepted student requests will appear here.';

  @override
  String get fillRequiredFields => 'Please fill in all required fields.';

  @override
  String get fieldRequired => 'Required';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get switchToFamily => 'Browse as family';

  @override
  String get switchToProvider => 'Back to provider dashboard';

  @override
  String get switchToTutor => 'Switch to Tutor dashboard';

  @override
  String get switchToMasterclass => 'Switch to Provider dashboard';

  @override
  String get genericLoadError => 'Something went wrong. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading…';

  @override
  String get listingNoLongerAvailable => 'This listing is no longer available';

  @override
  String get providerUnverifiedBanner =>
      'Your account is awaiting verification. Listings will stay in DRAFT until an admin approves your account.';

  @override
  String get providerEarningsBillingPending =>
      'Billing is not yet active. Commission statements and payouts will appear here once billing ships.';

  @override
  String get providerProfileSaved => 'Profile saved';

  @override
  String get providerMarkContacted => 'Mark contacted';

  @override
  String get providerComplete => 'Complete';

  @override
  String get providerContactNotRevealed =>
      'Contact details unlocked after acceptance';

  @override
  String get providerContactRevealed => 'Contact revealed';

  @override
  String get providerSubscribers => 'Subscribers';

  @override
  String get providerNoSubscribers => 'No subscribers yet';

  @override
  String get listingSubmittedForReview => 'Listing submitted for review';

  @override
  String get statusContacted => 'Contacted';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get filterAll => 'All';

  @override
  String get displayName => 'Display name';

  @override
  String get bio => 'Bio (optional)';

  @override
  String get subjects => 'Subjects';

  @override
  String get hourlyRate => 'Price per hour (QAR)';

  @override
  String get cityLabel => 'City';

  @override
  String get citySearchHint => 'Start typing a city…';

  @override
  String get cityNoResults => 'No cities found';

  @override
  String get availability => 'Availability';

  @override
  String get profileFormats => 'Teaching formats';

  @override
  String get profileAgeGroups => 'Age groups';

  @override
  String get profileLanguages => 'Languages';

  @override
  String get profileYearsExperience => 'Years of experience';

  @override
  String get profileCredentials => 'Credentials (optional)';

  @override
  String get profileAvatar => 'Profile photo (optional)';

  @override
  String get profileTrialAvailable => 'Offer trial lesson';

  @override
  String get profileSubmittedForReview => 'Profile submitted for review';

  @override
  String get suggestService => 'Suggest a service';

  @override
  String get suggestServiceHint =>
      'Missing something in Doha? Let us know what you\'d love to see.';

  @override
  String get suggestionCategory => 'Category (optional)';

  @override
  String get suggestionCategoryAny => 'Any';

  @override
  String get suggestionNeighborhood => 'Neighborhood (optional)';

  @override
  String get suggestionMessage => 'Your suggestion';

  @override
  String get suggestionMessageHint =>
      'Describe what you\'d love to find near you…';

  @override
  String get suggestionSubmit => 'Submit';

  @override
  String get suggestionSubmitted =>
      'Thanks! Your suggestion has been submitted.';

  @override
  String get mySuggestions => 'My suggestions';

  @override
  String get suggestionStatusNew => 'Submitted';

  @override
  String get suggestionStatusReviewed => 'Under review';

  @override
  String get suggestionStatusActedOn => 'Acted on';

  @override
  String get suggestionStatusDismissed => 'Dismissed';

  @override
  String get rateLimited => 'Rate limited. Please try again shortly.';

  @override
  String get other => 'Other';

  @override
  String get addCustomSubject => 'Add custom subject';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get photoFromGallery => 'Choose from gallery';

  @override
  String get photoFromCamera => 'Take a photo';

  @override
  String get writeReview => 'Write a review';

  @override
  String get rateThisTutor => 'Rate this tutor';

  @override
  String get editReview => 'Edit review';

  @override
  String get deleteReview => 'Delete review';

  @override
  String get deleteReviewConfirm =>
      'Are you sure you want to delete this review?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get reviewSubmitted => 'Review submitted';

  @override
  String get reviewUpdated => 'Review updated';

  @override
  String get reviewDeleted => 'Review deleted';

  @override
  String get reportReview => 'Report review';

  @override
  String get reviewReported => 'Thanks — we\'ll review this within 24 hours.';

  @override
  String get shareExperience => 'Share your experience…';

  @override
  String get submitting => 'Submitting…';

  @override
  String get submit => 'Submit';

  @override
  String get updating => 'Updating…';

  @override
  String get update => 'Update';

  @override
  String get tutorAccountUnderReview =>
      'Your tutor account is being reviewed. We\'ll notify you once it\'s approved.';

  @override
  String get fillTutorProfile =>
      'Fill in your tutor profile to get started as a tutor.';

  @override
  String get goBack => 'Go back';

  @override
  String get requestMasterclassProvider =>
      'Request to become a masterclass provider';

  @override
  String get continueWithCv => 'Continue to CV submission';

  @override
  String get submitCv => 'Submit your CV';

  @override
  String get masterclassCvTitle => 'Include your CV with your application';

  @override
  String get masterclassCvInstructions =>
      'A CV is required to apply as a masterclass provider. Upload one PDF file; other file formats are not accepted.';

  @override
  String get choosePdfCv => 'Choose CV (PDF only)';

  @override
  String get cvRequired => 'Please select your CV in PDF format.';

  @override
  String get cvPdfOnly => 'Only PDF files are accepted.';

  @override
  String get submitApplication => 'Submit application';

  @override
  String get masterclassRequestSent =>
      'Your request has been submitted. We\'ll review it shortly.';

  @override
  String get masterclassAccountUnderReview =>
      'Your masterclass provider request is being reviewed.';

  @override
  String get becomeTutor => 'Become a tutor';

  @override
  String get becomeMasterclassProvider => 'Become a masterclass provider';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get verificationRejected => 'Your application wasn\'t approved';

  @override
  String get verificationRejectedReason => 'Reason';

  @override
  String get requestAgain => 'Request again';

  @override
  String get editAndResubmit => 'Edit & resubmit';

  @override
  String get resubmitTutorProfile =>
      'Update your profile and resubmit it for review.';

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get cancelRequestTitle => 'Cancel request?';

  @override
  String get cancelRequestMessage =>
      'This withdraws your verification request. You can submit a new one later.';

  @override
  String get cancelRequestConfirm => 'Yes, cancel';

  @override
  String get keepRequest => 'Keep request';

  @override
  String get requestCancelled => 'Your request has been cancelled.';

  @override
  String get myRequestsTabListings => 'Enrollments';

  @override
  String get myRequestsTabTutors => 'Tutors';

  @override
  String get enroll => 'Enroll';

  @override
  String get enrolled => 'Enrolled';

  @override
  String get enrollmentSubmitted =>
      'You\'re enrolled — the provider will be in touch.';

  @override
  String get enrollmentCancelled => 'Your enrollment has been cancelled.';

  @override
  String get cancelEnrollment => 'Cancel enrollment';

  @override
  String get keepEnrollment => 'Keep enrollment';

  @override
  String get noEnrollmentsYet => 'No enrollments yet';

  @override
  String get cancelListingEnrollmentTitle => 'Cancel enrollment?';

  @override
  String get cancelListingEnrollmentMessage =>
      'This withdraws your enrollment for this listing. You can enroll again later.';

  @override
  String get clients => 'Clients';

  @override
  String get viewClients => 'View clients';

  @override
  String get noClientsYet => 'No clients yet';

  @override
  String get clientStatusUpdated => 'Status updated.';

  @override
  String get acceptEnrollmentTitle => 'Accept enrollment';

  @override
  String get rejectEnrollmentTitle => 'Reject enrollment';

  @override
  String get commentOptionalHint => 'Add a note for the family (optional).';

  @override
  String get commentRequiredHint =>
      'Let the family know why — a note is required to reject.';

  @override
  String get commentHint => 'Write a note…';

  @override
  String get inquire => 'Inquire';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get cancelInquiry => 'Cancel inquiry';

  @override
  String get cancelInquiryTitle => 'Cancel inquiry?';

  @override
  String get cancelInquiryMessage =>
      'This withdraws your inquiry to this tutor. You can send a new one later.';

  @override
  String get keepInquiry => 'Keep inquiry';

  @override
  String get inquiryCancelled => 'Your inquiry has been cancelled.';

  @override
  String get directions => 'Directions';

  @override
  String get directionsError => 'Couldn\'t open a map app';

  @override
  String get credentialsHint => 'Degrees & Certificates';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordHint =>
      'Enter your email and we’ll send you a 6-digit password reset code.';

  @override
  String get sendResetCode => 'Send reset code';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordResetSuccessful =>
      'Your password has been reset. You can now sign in.';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get fieldRegistrationUrl => 'Registration link';

  @override
  String get fieldRegistrationUrlOptional =>
      'Optional — users will open this link to register';

  @override
  String get invalidUrl => 'Enter a valid URL';

  @override
  String get registerForMasterclass => 'Register';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get passwordChangedSignInAgain =>
      'Password changed. Please sign in again.';

  @override
  String get joinMeeting => 'Join meeting';

  @override
  String get meetingLinkError => 'Couldn’t open the meeting link';

  @override
  String get eventScheduleTitle => 'Masterclass schedule';

  @override
  String get eventTypePrompt =>
      'Is this a one-time event or an ongoing masterclass?';

  @override
  String get eventOneTime => 'One-time event';

  @override
  String get eventOngoing => 'Ongoing';

  @override
  String get eventTypeRequired => 'Choose an event type';

  @override
  String get oneTimeEventWarningTitle => 'Create a one-time event?';

  @override
  String get oneTimeEventWarningMessage =>
      'One hour after its scheduled start, this masterclass will no longer be shown publicly and will return to Draft.';

  @override
  String get chooseEventDateTime => 'Choose date and time';

  @override
  String get futureEventDateRequired => 'Choose a date and time in the future';

  @override
  String get pauseProfile => 'Stop tutoring';

  @override
  String get activateProfile => 'Start tutoring';

  @override
  String get activateAlert => 'Activate Profile?';

  @override
  String get activateAlertLong =>
      'Your profile will be visible to clients and you will start recieving new inquiries.';

  @override
  String get pauseAlert => 'Pause Teaching?';

  @override
  String get pauseAlertLong =>
      'Your profile will no longer appear to clients and you will not receive new inquiries.';

  @override
  String get profileActivated => 'Your tutor profile has been activated.';

  @override
  String get profilePaused => 'Your tutor profile has been paused.';

  @override
  String get linkedinUrl => 'LinkedIn profile URL';

  @override
  String get linkedinUrlOptional =>
      'Optional — https://www.linkedin.com/in/your-profile';

  @override
  String get invalidLinkedinUrl => 'Enter a valid LinkedIn profile URL.';

  @override
  String get viewLinkedinProfile => 'View LinkedIn profile';

  @override
  String get linkedinOpenError => 'Couldn’t open the LinkedIn profile.';

  @override
  String get contactInformation => 'Contact information';

  @override
  String get contactInformationOptional =>
      'Optional — add up to 20 ways for users to contact you';

  @override
  String get contacts => 'Contacts';

  @override
  String get websitesAndSocialNetworks => 'Websites and social networks';

  @override
  String get contactType => 'Contact type';

  @override
  String get contactValue => 'Contact details or link';

  @override
  String get contactLabel => 'Label (optional)';

  @override
  String get contactLabelHint => 'For example: Reception';

  @override
  String get addContact => 'Add contact';

  @override
  String get remove => 'Remove';

  @override
  String get contactPhone => 'Phone';

  @override
  String get contactWebsite => 'Website';

  @override
  String get contactWhatsApp => 'WhatsApp';

  @override
  String get contactInstagram => 'Instagram';

  @override
  String get contactTelegram => 'Telegram';

  @override
  String get contactInvalidPhone => 'Enter a valid phone number';

  @override
  String get contactOpenError => 'Couldn’t open this contact';

  @override
  String get duplicateContact =>
      'The same contact cannot be added more than once';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'This permanently deletes your account and personal information. This action cannot be undone.';

  @override
  String get deleteAccountPasswordHint =>
      'Enter your current password to confirm';

  @override
  String get deleteAccountPasswordRequired => 'Enter your current password.';

  @override
  String get deleteAccountConfirm => 'Permanently delete';

  @override
  String get homeLocation => 'Home location';

  @override
  String get homeLocationSubtitle =>
      'Choose where distance from home is measured';

  @override
  String get setHomeLocation => 'Set home location';

  @override
  String get changeHomeLocation => 'Change home location';

  @override
  String get tapMapToSelectHome => 'Tap the map to select your home location.';

  @override
  String get useCurrentLocation => 'Use current location';

  @override
  String get saveHomeLocation => 'Save home location';

  @override
  String get homeLocationSaved => 'Home location saved.';

  @override
  String get distanceFrom => 'Calculate distance from';

  @override
  String get home => 'Home';

  @override
  String get currentLocation => 'Current location';

  @override
  String get homeLocationRequired =>
      'Set a home location before using distance from home.';

  @override
  String get locationPermissionDenied => 'Location permission was denied.';

  @override
  String get locationServicesDisabled => 'Location services are disabled.';

  @override
  String get locationUnavailable =>
      'Your current location could not be determined.';

  @override
  String get providerDashboard => 'Provider dashboard';

  @override
  String get regularListings => 'Listings';

  @override
  String get noRegularListingsYet => 'You don\'t own any listings yet';

  @override
  String get noMasterclassesYet => 'You haven\'t created any masterclasses yet';

  @override
  String get claimListing => 'Claim a listing';

  @override
  String get requestOwnership => 'Request ownership';

  @override
  String get ownershipRequestSent => 'Ownership request sent for review.';

  @override
  String get createMasterclass => 'Create masterclass';

  @override
  String get listingEvents => 'Events';

  @override
  String get createListingEvent => 'Create event';

  @override
  String get publishListingEvent => 'Publish event';

  @override
  String get eventPublishNotice =>
      'Publishing makes this event public immediately. Unfinished forms are saved on this device.';

  @override
  String get eventTitle => 'Event title';

  @override
  String get eventDescription => 'Description';

  @override
  String get eventStart => 'Start date and time';

  @override
  String get eventEnd => 'End date and time (optional)';

  @override
  String get eventLocation => 'Location (optional)';

  @override
  String get eventRegistrationUrl => 'Registration URL (optional)';

  @override
  String get eventRegister => 'Register';

  @override
  String get eventRequired => 'This field is required.';

  @override
  String get eventEndInvalid => 'End must be later than start.';

  @override
  String get eventNoEvents => 'No events yet.';

  @override
  String get eventViewAll => 'View all events';

  @override
  String get eventLoadMore => 'Load more';

  @override
  String get eventPublished => 'Event published.';

  @override
  String get eventPublishFailed => 'Could not publish. Please try again.';

  @override
  String get eventUncertain =>
      'The connection failed. Check the refreshed events before retrying: your event may already be published.';

  @override
  String get eventAccessDenied =>
      'You do not have access to publish events for this listing.';

  @override
  String get eventSignIn => 'Please sign in again to publish events.';

  @override
  String get eventLocalTime =>
      'Dates and times use your device’s local timezone.';

  @override
  String get eventClearEnd => 'Remove end time';

  @override
  String get followProvider => 'Follow provider';

  @override
  String get unfollowProvider => 'Unfollow';

  @override
  String get followedProviders => 'Followed providers';

  @override
  String get noFollowedProviders => 'You are not following any providers yet.';

  @override
  String get followUpdateError =>
      'Could not update your subscription. Please try again.';

  @override
  String get ownershipRequests => 'Ownership requests';

  @override
  String get noOwnershipRequests => 'No ownership requests yet';

  @override
  String ownershipReviewNote(String comment) {
    return 'Review note: $comment';
  }

  @override
  String get cancelOwnershipRequest => 'Cancel request';

  @override
  String get ownershipStatusPending => 'Pending';

  @override
  String get ownershipStatusApproved => 'Approved';

  @override
  String get ownershipStatusRejected => 'Rejected';

  @override
  String get ownershipStatusCancelled => 'Cancelled';

  @override
  String get ownershipRequested => 'Requested';

  @override
  String get searchListingsToClaim => 'Search listings by name';

  @override
  String get listingTags => 'Tags';

  @override
  String get listingTagsHint => 'Separate tags with commas';

  @override
  String get unpublishListingTitle => 'Take this listing offline?';

  @override
  String get unpublishListingBody =>
      'This listing is live. Saving changes removes it from the directory until it is approved again.';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get support => 'Support';

  @override
  String get linkOpenFailed => 'Could not open the link. Please try again.';

  @override
  String get privacyNotice => 'See how we handle your personal data:';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get termsAgree =>
      'I agree to the Terms of Use. Sabil Life has zero tolerance for objectionable content and abusive users.';

  @override
  String get termsRequired => 'Please accept the Terms of Use to continue.';

  @override
  String get reportReasonTitle => 'Why are you reporting this?';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonOffensive => 'Offensive or hateful';

  @override
  String get reportReasonHarassment => 'Harassment';

  @override
  String get reportReasonSexual => 'Sexual content';

  @override
  String get reportReasonFalse => 'False information';

  @override
  String get reportReasonOther => 'Other';

  @override
  String blockUser(String name) {
    return 'Block $name';
  }

  @override
  String get blockUserConfirm =>
      'You won\'t see anything this user publishes anymore, including listings, events and reviews. Our team will be notified. You can unblock them in Settings.';

  @override
  String get block => 'Block';

  @override
  String get userBlocked => 'User blocked.';

  @override
  String get reportListing => 'Report listing';

  @override
  String get reportEvent => 'Report event';

  @override
  String get reportProfile => 'Report profile';

  @override
  String get blockProvider => 'Block provider';

  @override
  String get moreActions => 'More actions';

  @override
  String get blockedUsers => 'Blocked users';

  @override
  String get noBlockedUsers => 'You haven\'t blocked anyone.';

  @override
  String get unblock => 'Unblock';

  @override
  String get userUnblocked => 'User unblocked.';

  @override
  String get sessionEnded => 'You have been signed out. Please sign in again.';

  @override
  String get textNotAllowed =>
      'This text contains language that isn\'t allowed.';
}
