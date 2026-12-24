// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ЭкоТрекер';

  @override
  String get tabHome => 'Главная';

  @override
  String get tabActions => 'Действия';

  @override
  String get tabAir => 'Воздух';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get onboardTitle => 'Маленькие шаги для чистого города';

  @override
  String get onboardText =>
      'Записывайте полезные действия, копите баллы и следите за воздухом в городах Казахстана.';

  @override
  String get start => 'Начать';

  @override
  String get signIn => 'Войти';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get toSignUp => 'Нет аккаунта? Регистрация';

  @override
  String get toSignIn => 'Уже есть аккаунт? Войти';

  @override
  String get email => 'Email';

  @override
  String get password => 'Пароль';

  @override
  String get name => 'Имя';

  @override
  String get signOut => 'Выйти';

  @override
  String get signOutConfirm => 'Выйти из аккаунта?';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get retry => 'Повторить';

  @override
  String get fieldRequired => 'Заполните поле';

  @override
  String get emailInvalid => 'Введите корректный email';

  @override
  String get passwordShort => 'Не менее 6 символов';

  @override
  String get errCredentials => 'Неверный email или пароль';

  @override
  String get errEmailInUse => 'Этот email уже зарегистрирован';

  @override
  String get errTooMany => 'Слишком много попыток. Попробуйте позже';

  @override
  String get errNetwork => 'Нет соединения. Проверьте интернет';

  @override
  String get errPermission => 'Нет доступа к данным';

  @override
  String get errServer => 'Сервер не ответил. Попробуйте ещё раз';

  @override
  String get errUnknown => 'Что-то пошло не так. Попробуйте ещё раз';

  @override
  String greeting(String name) {
    return 'Привет, $name!';
  }

  @override
  String get weekGoal => 'Цель недели';

  @override
  String pointsOf(int points, int goal) {
    return '$points из $goal баллов';
  }

  @override
  String level(int n) {
    return 'Уровень $n';
  }

  @override
  String get totalPoints => 'Всего баллов';

  @override
  String get totalActions => 'Действий';

  @override
  String get streak => 'Дней подряд';

  @override
  String get achievements => 'Достижения';

  @override
  String get achFirst => 'Первый шаг';

  @override
  String get achFirstDesc => 'Записать первое действие';

  @override
  String get achTen => 'Десятка';

  @override
  String get achTenDesc => 'Записать 10 действий';

  @override
  String get achStreak3 => 'Разгон';

  @override
  String get achStreak3Desc => '3 дня подряд';

  @override
  String get achStreak7 => 'Неделя без пропусков';

  @override
  String get achStreak7Desc => '7 дней подряд';

  @override
  String get achPoints100 => 'Сотня';

  @override
  String get achPoints100Desc => 'Набрать 100 баллов';

  @override
  String get achPoints500 => 'Эко-герой';

  @override
  String get achPoints500Desc => 'Набрать 500 баллов';

  @override
  String get achAll => 'Во всех делах';

  @override
  String get achAllDesc => 'Попробовать все категории';

  @override
  String get catTransport => 'Транспорт';

  @override
  String get catWaste => 'Отходы';

  @override
  String get catWater => 'Вода';

  @override
  String get catEnergy => 'Энергия';

  @override
  String get catFood => 'Питание';

  @override
  String get catNature => 'Природа';

  @override
  String get all => 'Все';

  @override
  String get actionsEmpty => 'Пока нет действий. Добавьте первое!';

  @override
  String get actionsEmptyFilter => 'В этой категории пока пусто';

  @override
  String get newAction => 'Новое действие';

  @override
  String get editAction => 'Изменить действие';

  @override
  String get actionTitle => 'Что сделали';

  @override
  String get actionTitleHint => 'Например: сдал пластик';

  @override
  String get category => 'Категория';

  @override
  String get quantity => 'Количество';

  @override
  String get date => 'Дата';

  @override
  String get note => 'Заметка';

  @override
  String pointsPlus(int n) {
    return '+$n баллов';
  }

  @override
  String get deleteConfirm => 'Удалить это действие?';

  @override
  String get saved => 'Сохранено';

  @override
  String get deleted => 'Удалено';

  @override
  String get queued => 'Нет связи: данные отправятся позже';

  @override
  String get airTitle => 'Качество воздуха';

  @override
  String get city => 'Город';

  @override
  String get aqiLabel => 'Европейский индекс AQI';

  @override
  String get aqiGood => 'Хорошо';

  @override
  String get aqiFair => 'Приемлемо';

  @override
  String get aqiModerate => 'Средне';

  @override
  String get aqiPoor => 'Плохо';

  @override
  String get aqiVeryPoor => 'Очень плохо';

  @override
  String get aqiExtreme => 'Крайне плохо';

  @override
  String get airTipGood =>
      'Отличный день, чтобы пройтись пешком или на велосипеде.';

  @override
  String get airTipBad =>
      'Лучше выбрать общественный транспорт вместо машины и сократить время на улице.';

  @override
  String get airEmpty => 'Для этого города сейчас нет данных';

  @override
  String updatedAt(String time) {
    return 'Данные на $time';
  }

  @override
  String get airSource => 'Источник: Open-Meteo, CAMS';

  @override
  String get editProfile => 'Редактировать профиль';

  @override
  String get about => 'О себе';

  @override
  String get weekGoalField => 'Цель недели, баллов';

  @override
  String get goalRange => 'Число от 10 до 1000';

  @override
  String get settings => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Система';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notifOn => 'Разрешены';

  @override
  String get notifOff => 'Выключены. Разрешите их в настройках телефона';

  @override
  String get notifToken => 'Токен устройства';

  @override
  String get copied => 'Скопировано';

  @override
  String get open => 'Открыть';
}
