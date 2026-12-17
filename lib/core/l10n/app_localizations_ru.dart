// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Sabil Life';

  @override
  String get navHome => 'Главная';

  @override
  String get navMap => 'Карта';

  @override
  String get navFavorites => 'Избранное';

  @override
  String get navSettings => 'Настройки';

  @override
  String get searchHint => 'Поиск школ, занятий…';

  @override
  String get searchTutorsHint => 'Поиск репетиторов, предметов…';

  @override
  String get nearYou => 'Рядом с вами';

  @override
  String get featured => 'Рекомендуемые';

  @override
  String get popularInDoha => 'Популярное в Дохе';

  @override
  String get catAll => 'Все';

  @override
  String get catSchools => 'Школы';

  @override
  String get catNurseries => 'Детские сады';

  @override
  String get catActivities => 'Занятия';

  @override
  String get catEntertainment => 'Развлечения';

  @override
  String get catTutoring => 'Репетиторы';

  @override
  String get catMasterclasses => 'Мастер-классы';

  @override
  String get catPartnerships => 'Партнёры';

  @override
  String distanceAway(String km) {
    return '$km км от вас';
  }

  @override
  String fromPrice(String price) {
    return 'от $price QAR';
  }

  @override
  String get free => 'Бесплатно';

  @override
  String get filters => 'Фильтры';

  @override
  String get sort => 'Сортировка';

  @override
  String get maxDistance => 'Макс. расстояние';

  @override
  String get priceRange => 'Диапазон цен';

  @override
  String get ageGroup => 'Возраст';

  @override
  String get anyAge => 'Любой возраст';

  @override
  String get apply => 'Применить';

  @override
  String get reset => 'Сбросить';

  @override
  String get sortDistance => 'Сначала ближайшие';

  @override
  String get sortRating => 'С высоким рейтингом';

  @override
  String get sortPriceLow => 'Цена: по возрастанию';

  @override
  String get sortPriceHigh => 'Цена: по убыванию';

  @override
  String get sortNewest => 'Сначала новые';

  @override
  String get sortExperience => 'Самые опытные';

  @override
  String get priceMin => 'Цена от (QAR)';

  @override
  String get priceMax => 'Цена до (QAR)';

  @override
  String get filterTrialOnly => 'Есть пробное занятие';

  @override
  String get save => 'Сохранить';

  @override
  String get saved => 'Сохранено';

  @override
  String get savedToFavorites => 'Сохранено в избранное';

  @override
  String get noFavorites => 'Пока ничего не сохранено';

  @override
  String get noFavoritesHint => 'Нажмите на сердечко, чтобы сохранить сюда';

  @override
  String get noResults => 'Ничего не найдено';

  @override
  String get noResultsHint => 'Попробуйте изменить фильтры или запрос';

  @override
  String get viewOnMap => 'Показать на карте';

  @override
  String reviews(int count) {
    return '$count отзывов';
  }

  @override
  String get about => 'О нас';

  @override
  String get aboutAppSubtitle => 'Семейный гид по Дохе';

  @override
  String get details => 'Подробности';

  @override
  String get highlights => 'Особенности';

  @override
  String get language => 'Язык';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String resultsCount(int count) {
    return '$count результатов';
  }

  @override
  String get seeAll => 'Все';

  @override
  String kmUnit(String km) {
    return '$km км';
  }

  @override
  String upToPrice(String price) {
    return 'до $price QAR';
  }

  @override
  String monthsAgo(int count) {
    return '$count мес. назад';
  }

  @override
  String get share => 'Поделиться';

  @override
  String get linkCopied => 'Ссылка скопирована';

  @override
  String get version => 'Версия';

  @override
  String get subjectMath => 'Математика';

  @override
  String get subjectArabic => 'Арабский язык';

  @override
  String get subjectEnglish => 'Английский язык';

  @override
  String get subjectScience => 'Естественные науки';

  @override
  String get subjectExamPrep => 'Подготовка к экзаменам';

  @override
  String get formatOneOnOne => 'Один на один';

  @override
  String get formatSmallGroup => 'Мини-группа';

  @override
  String get formatOnline => 'Онлайн';

  @override
  String get formatAtCentre => 'В центре';

  @override
  String perHour(String price) {
    return '$price QAR/час';
  }

  @override
  String get trialLesson => 'Пробное занятие';

  @override
  String yearsExperience(int years) {
    return 'Опыт: $years лет';
  }

  @override
  String get languagesLabel => 'Языки';

  @override
  String get viewCentre => 'Открыть центр';

  @override
  String get qualifications => 'Квалификация';

  @override
  String get centre => 'Центр';

  @override
  String get ourTutors => 'Наши репетиторы';

  @override
  String get thisWeekend => 'В эти выходные';

  @override
  String get nextWeek => 'На следующей неделе';

  @override
  String get later => 'Позже';

  @override
  String seatsLeft(int count) {
    return 'Осталось мест: $count';
  }

  @override
  String durationMinutes(int min) {
    return '$min мин';
  }

  @override
  String get withParent => 'С родителем';

  @override
  String get dropOff => 'Без родителей';

  @override
  String seriesCount(int count) {
    return 'Курс из $count занятий';
  }

  @override
  String get oneOffEvent => 'Разовое занятие';

  @override
  String get pickDate => 'Выберите дату';

  @override
  String perSession(String price) {
    return '$price QAR / занятие';
  }

  @override
  String get signIn => 'Войти';

  @override
  String get signOut => 'Выйти';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get register => 'Регистрация';

  @override
  String get login => 'Вход';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get passwordRequirements =>
      'Не менее 8 символов, не содержит только цифры, не распространённый пароль';

  @override
  String get passwordTooShort => 'Пароль должен содержать не менее 8 символов';

  @override
  String get emailInvalid => 'Введите корректный адрес электронной почты';

  @override
  String get fullName => 'Полное имя';

  @override
  String get roleFamily => 'Семья';

  @override
  String get roleProvider => 'Поставщик услуг';

  @override
  String get roleTutor => 'Центр репетиторства';

  @override
  String get roleMasterclass => 'Организатор мастер-классов';

  @override
  String get noAccountPrompt => 'Ещё нет аккаунта?';

  @override
  String get haveAccountPrompt => 'Уже есть аккаунт?';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get verifyEmailTitle => 'Подтвердите email';

  @override
  String codeSentTo(String email) {
    return 'Мы отправили 6-значный код на $email';
  }

  @override
  String get verificationCode => 'Код подтверждения';

  @override
  String get verify => 'Подтвердить';

  @override
  String get didntGetCode => 'Не получили код?';

  @override
  String get resendCode => 'Отправить снова';

  @override
  String get codeResent => 'Новый код отправлен.';

  @override
  String get demoLoginHint =>
      'Демо-аккаунты: family@demo · tutor@demo · mc@demo (пароль: demo1234)';

  @override
  String signedInAs(String name) {
    return 'Вы вошли как $name';
  }

  @override
  String get authSheetTitle => 'Войдите, чтобы продолжить';

  @override
  String get authSheetHint =>
      'Войдите или создайте аккаунт, чтобы отправить запрос.';

  @override
  String get request => 'Отправить запрос';

  @override
  String get requestSent =>
      'Запрос отправлен — поставщик скоро свяжется с вами.';

  @override
  String get inquiryComposerTitle => 'Отправить запрос';

  @override
  String get inquiryComposerHint =>
      'Расскажите репетитору немного о себе или ученике, а также о том, чего вы ищете.';

  @override
  String get send => 'Отправить';

  @override
  String get myRequests => 'Мои запросы';

  @override
  String get noRequestsYet => 'Запросов пока нет';

  @override
  String get requestStatusPending => 'В ожидании';

  @override
  String get requestStatusAccepted => 'Принят';

  @override
  String get requestStatusDeclined => 'Отклонён';

  @override
  String get requestStatusCancelled => 'Отменен';

  @override
  String get dashboard => 'Главная';

  @override
  String get myListings => 'Объявления';

  @override
  String get inquiries => 'Запросы';

  @override
  String get earnings => 'Доходы';

  @override
  String get providerSettings => 'Настройки';

  @override
  String welcomeBack(String name) {
    return 'С возвращением, $name';
  }

  @override
  String get underReviewBanner =>
      'Ваш аккаунт на проверке — объявления остаются в черновиках до одобрения.';

  @override
  String get metricActiveListings => 'Активные объявления';

  @override
  String get metricNewInquiries => 'Новые запросы';

  @override
  String get metricPendingCommission => 'Комиссия к оплате';

  @override
  String get newListing => 'Новое объявление';

  @override
  String get editListing => 'Редактировать';

  @override
  String get submitForReview => 'Отправить на проверку';

  @override
  String get saveDraft => 'Сохранить черновик';

  @override
  String get draftCanOnlySubmitWhenVerified =>
      'Подтвердите аккаунт, чтобы отправлять объявления на проверку.';

  @override
  String get statusDraft => 'Черновик';

  @override
  String get statusPending => 'На проверке';

  @override
  String get statusActive => 'Активно';

  @override
  String get statusRejected => 'Отклонено';

  @override
  String get fieldTitle => 'Название';

  @override
  String get fieldSubtitle => 'Подзаголовок';

  @override
  String get fieldNeighborhood => 'Район';

  @override
  String get fieldOnline => 'Онлайн';

  @override
  String get fieldOffline => 'Офлайн';

  @override
  String get fieldUrl => 'Ссылка на встречу';

  @override
  String get fieldPrice => 'Цена (QAR, от)';

  @override
  String get fieldDescription => 'Описание';

  @override
  String get fieldHighlights => 'Особенности';

  @override
  String get fieldImageUrl => 'Ссылка на изображение';

  @override
  String get fieldAddImage => 'Добавить изображение';

  @override
  String get fieldAddHighlight => 'Добавить особенность';

  @override
  String get noListingsYet => 'У вас пока нет объявлений';

  @override
  String get createFirstListing => 'Создать первое объявление';

  @override
  String get accept => 'Принять';

  @override
  String get decline => 'Отклонить';

  @override
  String get noInquiriesYet => 'Пока нет запросов';

  @override
  String commissionApplies(int amount) {
    return 'За принятого ученика взимается комиссия $amount QAR.';
  }

  @override
  String contactRevealed(String email) {
    return '$email — свяжитесь напрямую.';
  }

  @override
  String get acceptedStudents => 'Принятые ученики';

  @override
  String get pendingCommission => 'К оплате';

  @override
  String get paidCommission => 'Оплачено';

  @override
  String get commissionListEmpty =>
      'Принятые запросы будут отображаться здесь.';

  @override
  String get fillRequiredFields =>
      'Пожалуйста, заполните все обязательные поля.';

  @override
  String get fieldRequired => 'Обязательно';

  @override
  String minutesAgo(int count) {
    return '$count мин назад';
  }

  @override
  String hoursAgo(int count) {
    return '$count ч назад';
  }

  @override
  String daysAgo(int count) {
    return '$count дн назад';
  }

  @override
  String get switchToFamily => 'Перейти в семейный режим';

  @override
  String get switchToProvider => 'Вернуться в кабинет провайдера';

  @override
  String get switchToTutor => 'Перейти в кабинет репетитора';

  @override
  String get switchToMasterclass => 'Перейти в кабинет провайдера';

  @override
  String get genericLoadError => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get retry => 'Повторить';

  @override
  String get loading => 'Загрузка…';

  @override
  String get listingNoLongerAvailable => 'Это объявление больше недоступно';

  @override
  String get providerUnverifiedBanner =>
      'Ваш аккаунт ожидает верификации. Объявления останутся в статусе ЧЕРНОВИК до одобрения администратором.';

  @override
  String get providerEarningsBillingPending =>
      'Биллинг ещё не активен. Данные о комиссиях и выплатах появятся здесь после запуска биллинга.';

  @override
  String get providerProfileSaved => 'Профиль сохранён';

  @override
  String get providerMarkContacted => 'Отметить как связался';

  @override
  String get providerComplete => 'Завершить';

  @override
  String get providerContactNotRevealed =>
      'Контактные данные открываются после принятия';

  @override
  String get providerContactRevealed => 'Контакт открыт';

  @override
  String get providerSubscribers => 'Подписчики';

  @override
  String get providerNoSubscribers => 'Подписчиков пока нет';

  @override
  String get listingSubmittedForReview => 'Объявление отправлено на проверку';

  @override
  String get statusContacted => 'Связались';

  @override
  String get statusCompleted => 'Завершено';

  @override
  String get filterAll => 'Все';

  @override
  String get displayName => 'Отображаемое имя';

  @override
  String get bio => 'О себе (необязательно)';

  @override
  String get subjects => 'Предметы';

  @override
  String get hourlyRate => 'Цена за час (QAR)';

  @override
  String get cityLabel => 'Город';

  @override
  String get citySearchHint => 'Начните вводить город…';

  @override
  String get cityNoResults => 'Города не найдены';

  @override
  String get availability => 'Доступность';

  @override
  String get profileFormats => 'Форматы обучения';

  @override
  String get profileAgeGroups => 'Возрастные группы';

  @override
  String get profileLanguages => 'Языки';

  @override
  String get profileYearsExperience => 'Стаж (лет)';

  @override
  String get profileCredentials => 'Квалификация (необязательно)';

  @override
  String get profileAvatar => 'Фото профиля (необязательно)';

  @override
  String get profileTrialAvailable => 'Предлагать пробное занятие';

  @override
  String get profileSubmittedForReview => 'Профиль отправлен на проверку';

  @override
  String get suggestService => 'Предложить услугу';

  @override
  String get suggestServiceHint => 'Чего не хватает в Дохе? Расскажите нам.';

  @override
  String get suggestionCategory => 'Категория (необязательно)';

  @override
  String get suggestionCategoryAny => 'Любая';

  @override
  String get suggestionNeighborhood => 'Район (необязательно)';

  @override
  String get suggestionMessage => 'Ваше предложение';

  @override
  String get suggestionMessageHint => 'Опишите, что вы хотели бы найти рядом…';

  @override
  String get suggestionSubmit => 'Отправить';

  @override
  String get suggestionSubmitted => 'Спасибо! Ваше предложение отправлено.';

  @override
  String get mySuggestions => 'Мои предложения';

  @override
  String get suggestionStatusNew => 'Отправлено';

  @override
  String get suggestionStatusReviewed => 'На рассмотрении';

  @override
  String get suggestionStatusActedOn => 'Принято к действию';

  @override
  String get suggestionStatusDismissed => 'Отклонено';

  @override
  String get rateLimited => 'Слишком много запросов. Попробуйте позже.';

  @override
  String get other => 'Другое';

  @override
  String get addCustomSubject => 'Добавить свой предмет';

  @override
  String get changePhoto => 'Изменить фото';

  @override
  String get removePhoto => 'Удалить фото';

  @override
  String get photoFromGallery => 'Выбрать из галереи';

  @override
  String get photoFromCamera => 'Сделать фото';

  @override
  String get writeReview => 'Написать отзыв';

  @override
  String get rateThisTutor => 'Оцените репетитора';

  @override
  String get editReview => 'Редактировать отзыв';

  @override
  String get deleteReview => 'Удалить отзыв';

  @override
  String get deleteReviewConfirm =>
      'Вы уверены, что хотите удалить этот отзыв?';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get reviewSubmitted => 'Отзыв отправлен';

  @override
  String get reviewUpdated => 'Отзыв обновлён';

  @override
  String get reviewDeleted => 'Отзыв удалён';

  @override
  String get reportReview => 'Пожаловаться на отзыв';

  @override
  String get reviewReported =>
      'Спасибо! Мы рассмотрим жалобу в течение 24 часов.';

  @override
  String get shareExperience => 'Поделитесь впечатлениями…';

  @override
  String get submitting => 'Отправка…';

  @override
  String get submit => 'Отправить';

  @override
  String get updating => 'Обновление…';

  @override
  String get update => 'Обновить';

  @override
  String get tutorAccountUnderReview =>
      'Ваш аккаунт репетитора на проверке. Мы сообщим, когда он будет одобрен.';

  @override
  String get fillTutorProfile =>
      'Заполните профиль репетитора, чтобы начать работу.';

  @override
  String get goBack => 'Назад';

  @override
  String get requestMasterclassProvider =>
      'Подать заявку на организатора мастер-классов';

  @override
  String get continueWithCv => 'Перейти к отправке резюме';

  @override
  String get submitCv => 'Отправьте ваше резюме';

  @override
  String get masterclassCvTitle => 'Приложите резюме к заявке';

  @override
  String get masterclassCvInstructions =>
      'Для заявки на роль организатора мастер-классов требуется резюме. Загрузите один PDF-файл; другие форматы не принимаются.';

  @override
  String get choosePdfCv => 'Выбрать резюме (только PDF)';

  @override
  String get cvRequired => 'Выберите резюме в формате PDF.';

  @override
  String get cvPdfOnly => 'Принимаются только PDF-файлы.';

  @override
  String get submitApplication => 'Отправить заявку';

  @override
  String get masterclassRequestSent =>
      'Ваша заявка отправлена. Мы рассмотрим её в ближайшее время.';

  @override
  String get masterclassAccountUnderReview =>
      'Ваша заявка на организатора мастер-классов на рассмотрении.';

  @override
  String get becomeTutor => 'Стать репетитором';

  @override
  String get becomeMasterclassProvider => 'Стать организатором мастер-классов';

  @override
  String get editProfile => 'Редактировать профиль';

  @override
  String get verificationRejected => 'Ваша заявка не одобрена';

  @override
  String get verificationRejectedReason => 'Причина';

  @override
  String get requestAgain => 'Подать заявку снова';

  @override
  String get editAndResubmit => 'Изменить и отправить снова';

  @override
  String get resubmitTutorProfile =>
      'Обновите профиль и отправьте его на проверку снова.';

  @override
  String get cancelRequest => 'Отменить заявку';

  @override
  String get cancelRequestTitle => 'Отменить заявку?';

  @override
  String get cancelRequestMessage =>
      'Заявка на верификацию будет отозвана. Позже вы сможете подать новую.';

  @override
  String get cancelRequestConfirm => 'Да, отменить';

  @override
  String get keepRequest => 'Оставить заявку';

  @override
  String get requestCancelled => 'Ваша заявка отменена.';

  @override
  String get myRequestsTabListings => 'Записи';

  @override
  String get myRequestsTabTutors => 'Репетиторы';

  @override
  String get enroll => 'Записаться';

  @override
  String get enrolled => 'Вы записаны';

  @override
  String get enrollmentSubmitted => 'Вы записаны — провайдер свяжется с вами.';

  @override
  String get enrollmentCancelled => 'Ваша запись отменена.';

  @override
  String get cancelEnrollment => 'Отменить запись';

  @override
  String get keepEnrollment => 'Оставить запись';

  @override
  String get noEnrollmentsYet => 'Пока нет записей';

  @override
  String get cancelListingEnrollmentTitle => 'Отменить запись?';

  @override
  String get cancelListingEnrollmentMessage =>
      'Это отменит вашу запись на это занятие. Позже вы сможете записаться снова.';

  @override
  String get clients => 'Клиенты';

  @override
  String get viewClients => 'Посмотреть клиентов';

  @override
  String get noClientsYet => 'Пока нет клиентов';

  @override
  String get clientStatusUpdated => 'Статус обновлён.';

  @override
  String get acceptEnrollmentTitle => 'Принять запись';

  @override
  String get rejectEnrollmentTitle => 'Отклонить запись';

  @override
  String get commentOptionalHint =>
      'Добавьте примечание для семьи (необязательно).';

  @override
  String get commentRequiredHint =>
      'Укажите причину — для отклонения нужно примечание.';

  @override
  String get commentHint => 'Напишите примечание…';

  @override
  String get inquire => 'Отправить запрос';

  @override
  String get statusCancelled => 'Отменён';

  @override
  String get cancelInquiry => 'Отменить запрос';

  @override
  String get cancelInquiryTitle => 'Отменить запрос?';

  @override
  String get cancelInquiryMessage =>
      'Ваш запрос этому репетитору будет отозван. Позже вы сможете отправить новый.';

  @override
  String get keepInquiry => 'Оставить запрос';

  @override
  String get inquiryCancelled => 'Ваш запрос отменён.';

  @override
  String get directions => 'Маршрут';

  @override
  String get directionsError => 'Не удалось открыть приложение карт';

  @override
  String get credentialsHint => 'Степень и сертификаты';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get forgotPasswordHint =>
      'Введите адрес электронной почты, и мы отправим 6-значный код для сброса пароля.';

  @override
  String get sendResetCode => 'Отправить код';

  @override
  String get resetPassword => 'Сбросить пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmNewPassword => 'Подтвердите новый пароль';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get passwordResetSuccessful =>
      'Пароль успешно изменён. Теперь вы можете войти.';

  @override
  String get backToSignIn => 'Вернуться ко входу';

  @override
  String get fieldRegistrationUrl => 'Ссылка для регистрации';

  @override
  String get fieldRegistrationUrlOptional =>
      'Необязательно — пользователи перейдут по этой ссылке для регистрации';

  @override
  String get invalidUrl => 'Введите корректную ссылку';

  @override
  String get registerForMasterclass => 'Зарегистрироваться';

  @override
  String get changePassword => 'Изменить пароль';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get passwordChangedSignInAgain => 'Пароль изменён. Войдите снова.';

  @override
  String get joinMeeting => 'Присоединиться к встрече';

  @override
  String get meetingLinkError => 'Не удалось открыть ссылку на встречу';

  @override
  String get eventScheduleTitle => 'Расписание мастер-класса';

  @override
  String get eventTypePrompt =>
      'Это разовое событие или регулярный мастер-класс?';

  @override
  String get eventOneTime => 'Разовое событие';

  @override
  String get eventOngoing => 'Регулярный';

  @override
  String get eventTypeRequired => 'Выберите тип события';

  @override
  String get oneTimeEventWarningTitle => 'Создать разовое событие?';

  @override
  String get oneTimeEventWarningMessage =>
      'Через час после назначенного времени мастер-класс перестанет отображаться публично и вернётся в черновики.';

  @override
  String get chooseEventDateTime => 'Выберите дату и время';

  @override
  String get futureEventDateRequired => 'Выберите будущие дату и время';

  @override
  String get pauseProfile => 'Приостановить уроки';

  @override
  String get activateProfile => 'Возобновить уроки';

  @override
  String get activateAlert => 'Активировать профайл?';

  @override
  String get activateAlertLong =>
      'Ваш учительский профайл будет виден пользователям и вы будете получать запросы';

  @override
  String get pauseAlert => 'Приостановить репетиторство?';

  @override
  String get pauseAlertLong =>
      'Ваш учительский профайл не будет виден пользователям и вы не будете получать запросы';

  @override
  String get profileActivated => 'Ваш учительский профайл был активирован.';

  @override
  String get profilePaused => 'Ваш учительский профайл был приостановлен.';

  @override
  String get linkedinUrl => 'Ссылка на профиль LinkedIn';

  @override
  String get linkedinUrlOptional =>
      'Необязательно — https://www.linkedin.com/in/your-profile';

  @override
  String get invalidLinkedinUrl =>
      'Введите корректную ссылку на профиль LinkedIn.';

  @override
  String get viewLinkedinProfile => 'Открыть профиль LinkedIn';

  @override
  String get linkedinOpenError => 'Не удалось открыть профиль LinkedIn.';

  @override
  String get contactInformation => 'Контактная информация';

  @override
  String get contactInformationOptional =>
      'Необязательно — добавьте до 20 способов связи';

  @override
  String get contacts => 'Контакты';

  @override
  String get websitesAndSocialNetworks => 'Сайты и социальные сети';

  @override
  String get contactType => 'Тип контакта';

  @override
  String get contactValue => 'Контактные данные или ссылка';

  @override
  String get contactLabel => 'Название (необязательно)';

  @override
  String get contactLabelHint => 'Например: Ресепшен';

  @override
  String get addContact => 'Добавить контакт';

  @override
  String get remove => 'Удалить';

  @override
  String get contactPhone => 'Телефон';

  @override
  String get contactWebsite => 'Сайт';

  @override
  String get contactWhatsApp => 'WhatsApp';

  @override
  String get contactInstagram => 'Instagram';

  @override
  String get contactTelegram => 'Telegram';

  @override
  String get contactInvalidPhone => 'Введите корректный номер телефона';

  @override
  String get contactOpenError => 'Не удалось открыть контакт';

  @override
  String get duplicateContact =>
      'Один и тот же контакт нельзя добавлять несколько раз';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountWarning =>
      'Ваш аккаунт и личные данные будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String get deleteAccountPasswordHint =>
      'Введите текущий пароль для подтверждения';

  @override
  String get deleteAccountPasswordRequired => 'Введите текущий пароль.';

  @override
  String get deleteAccountConfirm => 'Удалить навсегда';

  @override
  String get homeLocation => 'Домашний адрес';

  @override
  String get homeLocationSubtitle =>
      'Выберите точку, от которой измеряется расстояние от дома';

  @override
  String get setHomeLocation => 'Указать домашний адрес';

  @override
  String get changeHomeLocation => 'Изменить домашний адрес';

  @override
  String get tapMapToSelectHome =>
      'Нажмите на карту, чтобы выбрать домашний адрес.';

  @override
  String get useCurrentLocation => 'Использовать текущее местоположение';

  @override
  String get saveHomeLocation => 'Сохранить домашний адрес';

  @override
  String get homeLocationSaved => 'Домашний адрес сохранён.';

  @override
  String get distanceFrom => 'Рассчитывать расстояние от';

  @override
  String get home => 'Дома';

  @override
  String get currentLocation => 'Текущего местоположения';

  @override
  String get homeLocationRequired => 'Сначала укажите домашний адрес.';

  @override
  String get locationPermissionDenied => 'Доступ к местоположению запрещён.';

  @override
  String get locationServicesDisabled => 'Службы геолокации отключены.';

  @override
  String get locationUnavailable =>
      'Не удалось определить текущее местоположение.';

  @override
  String get providerDashboard => 'Панель провайдера';

  @override
  String get regularListings => 'Объявления';

  @override
  String get noRegularListingsYet =>
      'У вас пока нет принадлежащих вам объявлений';

  @override
  String get noMasterclassesYet => 'Вы ещё не создали мастер-классы';

  @override
  String get claimListing => 'Запросить владение объявлением';

  @override
  String get requestOwnership => 'Запросить владение';

  @override
  String get ownershipRequestSent => 'Запрос владения отправлен на проверку.';

  @override
  String get createMasterclass => 'Создать мастер-класс';

  @override
  String get listingEvents => 'События';

  @override
  String get createListingEvent => 'Создать событие';

  @override
  String get publishListingEvent => 'Опубликовать событие';

  @override
  String get eventPublishNotice =>
      'После публикации событие сразу станет общедоступным. Незавершённая форма сохраняется на устройстве.';

  @override
  String get eventTitle => 'Название события';

  @override
  String get eventDescription => 'Описание';

  @override
  String get eventStart => 'Дата и время начала';

  @override
  String get eventEnd => 'Дата и время окончания (необязательно)';

  @override
  String get eventLocation => 'Место (необязательно)';

  @override
  String get eventRegistrationUrl => 'Ссылка для регистрации (необязательно)';

  @override
  String get eventRegister => 'Зарегистрироваться';

  @override
  String get eventRequired => 'Обязательное поле.';

  @override
  String get eventEndInvalid => 'Окончание должно быть позже начала.';

  @override
  String get eventNoEvents => 'Событий пока нет.';

  @override
  String get eventViewAll => 'Все события';

  @override
  String get eventLoadMore => 'Загрузить ещё';

  @override
  String get eventPublished => 'Событие опубликовано.';

  @override
  String get eventPublishFailed =>
      'Не удалось опубликовать. Попробуйте ещё раз.';

  @override
  String get eventUncertain =>
      'Соединение прервано. Проверьте обновлённый список перед повторной попыткой: событие могло быть опубликовано.';

  @override
  String get eventAccessDenied =>
      'У вас нет доступа к публикации событий для этого объявления.';

  @override
  String get eventSignIn => 'Войдите снова, чтобы публиковать события.';

  @override
  String get eventLocalTime =>
      'Дата и время указаны в часовом поясе устройства.';

  @override
  String get eventClearEnd => 'Убрать время окончания';

  @override
  String get followProvider => 'Подписаться на организатора';

  @override
  String get unfollowProvider => 'Отписаться';

  @override
  String get followedProviders => 'Мои подписки';

  @override
  String get noFollowedProviders =>
      'Вы пока не подписаны ни на одного организатора.';

  @override
  String get followUpdateError =>
      'Не удалось изменить подписку. Попробуйте ещё раз.';

  @override
  String get ownershipRequests => 'Запросы на владение';

  @override
  String get noOwnershipRequests => 'Запросов на владение пока нет';

  @override
  String ownershipReviewNote(String comment) {
    return 'Комментарий проверки: $comment';
  }

  @override
  String get cancelOwnershipRequest => 'Отменить запрос';

  @override
  String get ownershipStatusPending => 'На рассмотрении';

  @override
  String get ownershipStatusApproved => 'Одобрено';

  @override
  String get ownershipStatusRejected => 'Отклонено';

  @override
  String get ownershipStatusCancelled => 'Отменено';

  @override
  String get ownershipRequested => 'Запрос отправлен';

  @override
  String get searchListingsToClaim => 'Поиск по названию';

  @override
  String get listingTags => 'Теги';

  @override
  String get listingTagsHint => 'Разделяйте теги запятыми';

  @override
  String get unpublishListingTitle => 'Снять объявление с публикации?';

  @override
  String get unpublishListingBody =>
      'Это объявление опубликовано. После сохранения изменений оно пропадёт из каталога до повторного одобрения.';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get support => 'Поддержка';

  @override
  String get linkOpenFailed => 'Не удалось открыть ссылку. Попробуйте ещё раз.';

  @override
  String get privacyNotice => 'Как мы обрабатываем ваши персональные данные:';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get termsAgree =>
      'Я принимаю Условия использования. Sabil Life не допускает недопустимый контент и оскорбительное поведение пользователей.';

  @override
  String get termsRequired =>
      'Чтобы продолжить, примите Условия использования.';

  @override
  String get reportReasonTitle => 'Почему вы жалуетесь?';

  @override
  String get reportReasonSpam => 'Спам';

  @override
  String get reportReasonOffensive => 'Оскорбления или разжигание ненависти';

  @override
  String get reportReasonHarassment => 'Травля или преследование';

  @override
  String get reportReasonSexual => 'Сексуальный контент';

  @override
  String get reportReasonFalse => 'Ложная информация';

  @override
  String get reportReasonOther => 'Другое';

  @override
  String blockUser(String name) {
    return 'Заблокировать: $name';
  }

  @override
  String get blockUserConfirm =>
      'Вы больше не увидите ничего от этого пользователя: объявления, события и отзывы. Наша команда получит уведомление. Разблокировать можно в настройках.';

  @override
  String get block => 'Заблокировать';

  @override
  String get userBlocked => 'Пользователь заблокирован.';

  @override
  String get reportListing => 'Пожаловаться на объявление';

  @override
  String get reportEvent => 'Пожаловаться на событие';

  @override
  String get reportProfile => 'Пожаловаться на профиль';

  @override
  String get blockProvider => 'Заблокировать автора';

  @override
  String get moreActions => 'Другие действия';

  @override
  String get blockedUsers => 'Заблокированные пользователи';

  @override
  String get noBlockedUsers => 'Вы никого не заблокировали.';

  @override
  String get unblock => 'Разблокировать';

  @override
  String get userUnblocked => 'Пользователь разблокирован.';

  @override
  String get sessionEnded => 'Вы вышли из аккаунта. Войдите снова.';

  @override
  String get textNotAllowed => 'Текст содержит недопустимые выражения.';
}
