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
    Locale('en'),
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'ЭкоТрекер'**
  String get appTitle;

  /// No description provided for @tabHome.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get tabHome;

  /// No description provided for @tabActions.
  ///
  /// In ru, this message translates to:
  /// **'Действия'**
  String get tabActions;

  /// No description provided for @tabAir.
  ///
  /// In ru, this message translates to:
  /// **'Воздух'**
  String get tabAir;

  /// No description provided for @tabProfile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get tabProfile;

  /// No description provided for @onboardTitle.
  ///
  /// In ru, this message translates to:
  /// **'Маленькие шаги для чистого города'**
  String get onboardTitle;

  /// No description provided for @onboardText.
  ///
  /// In ru, this message translates to:
  /// **'Записывайте полезные действия, копите баллы и следите за воздухом в городах Казахстана.'**
  String get onboardText;

  /// No description provided for @start.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get start;

  /// No description provided for @signIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрироваться'**
  String get signUp;

  /// No description provided for @toSignUp.
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта? Регистрация'**
  String get toSignUp;

  /// No description provided for @toSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт? Войти'**
  String get toSignIn;

  /// No description provided for @email.
  ///
  /// In ru, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get password;

  /// No description provided for @name.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get name;

  /// No description provided for @signOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get signOut;

  /// No description provided for @signOutConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта?'**
  String get signOutConfirm;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;

  /// No description provided for @fieldRequired.
  ///
  /// In ru, this message translates to:
  /// **'Заполните поле'**
  String get fieldRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In ru, this message translates to:
  /// **'Введите корректный email'**
  String get emailInvalid;

  /// No description provided for @passwordShort.
  ///
  /// In ru, this message translates to:
  /// **'Не менее 6 символов'**
  String get passwordShort;

  /// No description provided for @errCredentials.
  ///
  /// In ru, this message translates to:
  /// **'Неверный email или пароль'**
  String get errCredentials;

  /// No description provided for @errEmailInUse.
  ///
  /// In ru, this message translates to:
  /// **'Этот email уже зарегистрирован'**
  String get errEmailInUse;

  /// No description provided for @errTooMany.
  ///
  /// In ru, this message translates to:
  /// **'Слишком много попыток. Попробуйте позже'**
  String get errTooMany;

  /// No description provided for @errNetwork.
  ///
  /// In ru, this message translates to:
  /// **'Нет соединения. Проверьте интернет'**
  String get errNetwork;

  /// No description provided for @errPermission.
  ///
  /// In ru, this message translates to:
  /// **'Нет доступа к данным'**
  String get errPermission;

  /// No description provided for @errServer.
  ///
  /// In ru, this message translates to:
  /// **'Сервер не ответил. Попробуйте ещё раз'**
  String get errServer;

  /// No description provided for @errUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так. Попробуйте ещё раз'**
  String get errUnknown;

  /// No description provided for @greeting.
  ///
  /// In ru, this message translates to:
  /// **'Привет, {name}!'**
  String greeting(String name);

  /// No description provided for @weekGoal.
  ///
  /// In ru, this message translates to:
  /// **'Цель недели'**
  String get weekGoal;

  /// No description provided for @pointsOf.
  ///
  /// In ru, this message translates to:
  /// **'{points} из {goal} баллов'**
  String pointsOf(int points, int goal);

  /// No description provided for @level.
  ///
  /// In ru, this message translates to:
  /// **'Уровень {n}'**
  String level(int n);

  /// No description provided for @totalPoints.
  ///
  /// In ru, this message translates to:
  /// **'Всего баллов'**
  String get totalPoints;

  /// No description provided for @totalActions.
  ///
  /// In ru, this message translates to:
  /// **'Действий'**
  String get totalActions;

  /// No description provided for @streak.
  ///
  /// In ru, this message translates to:
  /// **'Дней подряд'**
  String get streak;

  /// No description provided for @achievements.
  ///
  /// In ru, this message translates to:
  /// **'Достижения'**
  String get achievements;

  /// No description provided for @achFirst.
  ///
  /// In ru, this message translates to:
  /// **'Первый шаг'**
  String get achFirst;

  /// No description provided for @achFirstDesc.
  ///
  /// In ru, this message translates to:
  /// **'Записать первое действие'**
  String get achFirstDesc;

  /// No description provided for @achTen.
  ///
  /// In ru, this message translates to:
  /// **'Десятка'**
  String get achTen;

  /// No description provided for @achTenDesc.
  ///
  /// In ru, this message translates to:
  /// **'Записать 10 действий'**
  String get achTenDesc;

  /// No description provided for @achStreak3.
  ///
  /// In ru, this message translates to:
  /// **'Разгон'**
  String get achStreak3;

  /// No description provided for @achStreak3Desc.
  ///
  /// In ru, this message translates to:
  /// **'3 дня подряд'**
  String get achStreak3Desc;

  /// No description provided for @achStreak7.
  ///
  /// In ru, this message translates to:
  /// **'Неделя без пропусков'**
  String get achStreak7;

  /// No description provided for @achStreak7Desc.
  ///
  /// In ru, this message translates to:
  /// **'7 дней подряд'**
  String get achStreak7Desc;

  /// No description provided for @achPoints100.
  ///
  /// In ru, this message translates to:
  /// **'Сотня'**
  String get achPoints100;

  /// No description provided for @achPoints100Desc.
  ///
  /// In ru, this message translates to:
  /// **'Набрать 100 баллов'**
  String get achPoints100Desc;

  /// No description provided for @achPoints500.
  ///
  /// In ru, this message translates to:
  /// **'Эко-герой'**
  String get achPoints500;

  /// No description provided for @achPoints500Desc.
  ///
  /// In ru, this message translates to:
  /// **'Набрать 500 баллов'**
  String get achPoints500Desc;

  /// No description provided for @achAll.
  ///
  /// In ru, this message translates to:
  /// **'Во всех делах'**
  String get achAll;

  /// No description provided for @achAllDesc.
  ///
  /// In ru, this message translates to:
  /// **'Попробовать все категории'**
  String get achAllDesc;

  /// No description provided for @catTransport.
  ///
  /// In ru, this message translates to:
  /// **'Транспорт'**
  String get catTransport;

  /// No description provided for @catWaste.
  ///
  /// In ru, this message translates to:
  /// **'Отходы'**
  String get catWaste;

  /// No description provided for @catWater.
  ///
  /// In ru, this message translates to:
  /// **'Вода'**
  String get catWater;

  /// No description provided for @catEnergy.
  ///
  /// In ru, this message translates to:
  /// **'Энергия'**
  String get catEnergy;

  /// No description provided for @catFood.
  ///
  /// In ru, this message translates to:
  /// **'Питание'**
  String get catFood;

  /// No description provided for @catNature.
  ///
  /// In ru, this message translates to:
  /// **'Природа'**
  String get catNature;

  /// No description provided for @all.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get all;

  /// No description provided for @actionsEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет действий. Добавьте первое!'**
  String get actionsEmpty;

  /// No description provided for @actionsEmptyFilter.
  ///
  /// In ru, this message translates to:
  /// **'В этой категории пока пусто'**
  String get actionsEmptyFilter;

  /// No description provided for @newAction.
  ///
  /// In ru, this message translates to:
  /// **'Новое действие'**
  String get newAction;

  /// No description provided for @editAction.
  ///
  /// In ru, this message translates to:
  /// **'Изменить действие'**
  String get editAction;

  /// No description provided for @actionTitle.
  ///
  /// In ru, this message translates to:
  /// **'Что сделали'**
  String get actionTitle;

  /// No description provided for @actionTitleHint.
  ///
  /// In ru, this message translates to:
  /// **'Например: сдал пластик'**
  String get actionTitleHint;

  /// No description provided for @category.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get category;

  /// No description provided for @quantity.
  ///
  /// In ru, this message translates to:
  /// **'Количество'**
  String get quantity;

  /// No description provided for @date.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get date;

  /// No description provided for @note.
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get note;

  /// No description provided for @pointsPlus.
  ///
  /// In ru, this message translates to:
  /// **'+{n} баллов'**
  String pointsPlus(int n);

  /// No description provided for @deleteConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить это действие?'**
  String get deleteConfirm;

  /// No description provided for @saved.
  ///
  /// In ru, this message translates to:
  /// **'Сохранено'**
  String get saved;

  /// No description provided for @deleted.
  ///
  /// In ru, this message translates to:
  /// **'Удалено'**
  String get deleted;

  /// No description provided for @queued.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи: данные отправятся позже'**
  String get queued;

  /// No description provided for @airTitle.
  ///
  /// In ru, this message translates to:
  /// **'Качество воздуха'**
  String get airTitle;

  /// No description provided for @city.
  ///
  /// In ru, this message translates to:
  /// **'Город'**
  String get city;

  /// No description provided for @aqiLabel.
  ///
  /// In ru, this message translates to:
  /// **'Европейский индекс AQI'**
  String get aqiLabel;

  /// No description provided for @aqiGood.
  ///
  /// In ru, this message translates to:
  /// **'Хорошо'**
  String get aqiGood;

  /// No description provided for @aqiFair.
  ///
  /// In ru, this message translates to:
  /// **'Приемлемо'**
  String get aqiFair;

  /// No description provided for @aqiModerate.
  ///
  /// In ru, this message translates to:
  /// **'Средне'**
  String get aqiModerate;

  /// No description provided for @aqiPoor.
  ///
  /// In ru, this message translates to:
  /// **'Плохо'**
  String get aqiPoor;

  /// No description provided for @aqiVeryPoor.
  ///
  /// In ru, this message translates to:
  /// **'Очень плохо'**
  String get aqiVeryPoor;

  /// No description provided for @aqiExtreme.
  ///
  /// In ru, this message translates to:
  /// **'Крайне плохо'**
  String get aqiExtreme;

  /// No description provided for @airTipGood.
  ///
  /// In ru, this message translates to:
  /// **'Отличный день, чтобы пройтись пешком или на велосипеде.'**
  String get airTipGood;

  /// No description provided for @airTipBad.
  ///
  /// In ru, this message translates to:
  /// **'Лучше выбрать общественный транспорт вместо машины и сократить время на улице.'**
  String get airTipBad;

  /// No description provided for @airEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Для этого города сейчас нет данных'**
  String get airEmpty;

  /// No description provided for @updatedAt.
  ///
  /// In ru, this message translates to:
  /// **'Данные на {time}'**
  String updatedAt(String time);

  /// No description provided for @airSource.
  ///
  /// In ru, this message translates to:
  /// **'Источник: Open-Meteo, CAMS'**
  String get airSource;

  /// No description provided for @editProfile.
  ///
  /// In ru, this message translates to:
  /// **'Редактировать профиль'**
  String get editProfile;

  /// No description provided for @about.
  ///
  /// In ru, this message translates to:
  /// **'О себе'**
  String get about;

  /// No description provided for @weekGoalField.
  ///
  /// In ru, this message translates to:
  /// **'Цель недели, баллов'**
  String get weekGoalField;

  /// No description provided for @goalRange.
  ///
  /// In ru, this message translates to:
  /// **'Число от 10 до 1000'**
  String get goalRange;

  /// No description provided for @settings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Система'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @notifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notifications;

  /// No description provided for @notifOn.
  ///
  /// In ru, this message translates to:
  /// **'Разрешены'**
  String get notifOn;

  /// No description provided for @notifOff.
  ///
  /// In ru, this message translates to:
  /// **'Выключены. Разрешите их в настройках телефона'**
  String get notifOff;

  /// No description provided for @notifToken.
  ///
  /// In ru, this message translates to:
  /// **'Токен устройства'**
  String get notifToken;

  /// No description provided for @copied.
  ///
  /// In ru, this message translates to:
  /// **'Скопировано'**
  String get copied;

  /// No description provided for @open.
  ///
  /// In ru, this message translates to:
  /// **'Открыть'**
  String get open;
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
