// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'ЭкоТрекер';

  @override
  String get tabHome => 'Басты бет';

  @override
  String get tabActions => 'Әрекеттер';

  @override
  String get tabAir => 'Ауа';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get onboardTitle => 'Таза қала үшін шағын қадамдар';

  @override
  String get onboardText =>
      'Пайдалы әрекеттерді жазып, ұпай жинаңыз және Қазақстан қалаларының ауасын бақылаңыз.';

  @override
  String get start => 'Бастау';

  @override
  String get signIn => 'Кіру';

  @override
  String get signUp => 'Тіркелу';

  @override
  String get toSignUp => 'Аккаунтыңыз жоқ па? Тіркелу';

  @override
  String get toSignIn => 'Аккаунтыңыз бар ма? Кіру';

  @override
  String get email => 'Email';

  @override
  String get password => 'Құпиясөз';

  @override
  String get name => 'Аты';

  @override
  String get signOut => 'Шығу';

  @override
  String get signOutConfirm => 'Аккаунттан шығасыз ба?';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get save => 'Сақтау';

  @override
  String get delete => 'Жою';

  @override
  String get retry => 'Қайталау';

  @override
  String get fieldRequired => 'Өрісті толтырыңыз';

  @override
  String get emailInvalid => 'Дұрыс email енгізіңіз';

  @override
  String get passwordShort => 'Кемінде 6 таңба';

  @override
  String get errCredentials => 'Email немесе құпиясөз қате';

  @override
  String get errEmailInUse => 'Бұл email тіркелген';

  @override
  String get errTooMany => 'Әрекет тым көп. Кейінірек көріңіз';

  @override
  String get errNetwork => 'Байланыс жоқ. Интернетті тексеріңіз';

  @override
  String get errPermission => 'Деректерге рұқсат жоқ';

  @override
  String get errServer => 'Сервер жауап бермеді. Қайталап көріңіз';

  @override
  String get errUnknown => 'Қате орын алды. Қайталап көріңіз';

  @override
  String greeting(String name) {
    return 'Сәлем, $name!';
  }

  @override
  String get weekGoal => 'Апталық мақсат';

  @override
  String pointsOf(int points, int goal) {
    return '$goal ұпайдан $points';
  }

  @override
  String level(int n) {
    return '$n-деңгей';
  }

  @override
  String get totalPoints => 'Барлық ұпай';

  @override
  String get totalActions => 'Әрекеттер';

  @override
  String get streak => 'Қатарынан күн';

  @override
  String get achievements => 'Жетістіктер';

  @override
  String get achFirst => 'Алғашқы қадам';

  @override
  String get achFirstDesc => 'Бірінші әрекетті жазу';

  @override
  String get achTen => 'Ондық';

  @override
  String get achTenDesc => '10 әрекет жазу';

  @override
  String get achStreak3 => 'Қарқын';

  @override
  String get achStreak3Desc => 'Қатарынан 3 күн';

  @override
  String get achStreak7 => 'Үзіліссіз апта';

  @override
  String get achStreak7Desc => 'Қатарынан 7 күн';

  @override
  String get achPoints100 => 'Жүздік';

  @override
  String get achPoints100Desc => '100 ұпай жинау';

  @override
  String get achPoints500 => 'Эко-батыр';

  @override
  String get achPoints500Desc => '500 ұпай жинау';

  @override
  String get achAll => 'Жан-жақты';

  @override
  String get achAllDesc => 'Барлық санатты байқап көру';

  @override
  String get catTransport => 'Көлік';

  @override
  String get catWaste => 'Қалдықтар';

  @override
  String get catWater => 'Су';

  @override
  String get catEnergy => 'Энергия';

  @override
  String get catFood => 'Тамақтану';

  @override
  String get catNature => 'Табиғат';

  @override
  String get all => 'Барлығы';

  @override
  String get actionsEmpty => 'Әзірге әрекет жоқ. Біріншісін қосыңыз!';

  @override
  String get actionsEmptyFilter => 'Бұл санат әзірге бос';

  @override
  String get newAction => 'Жаңа әрекет';

  @override
  String get editAction => 'Әрекетті өзгерту';

  @override
  String get actionTitle => 'Не істедіңіз';

  @override
  String get actionTitleHint => 'Мысалы: пластик тапсырдым';

  @override
  String get category => 'Санат';

  @override
  String get quantity => 'Саны';

  @override
  String get date => 'Күні';

  @override
  String get note => 'Ескертпе';

  @override
  String pointsPlus(int n) {
    return '+$n ұпай';
  }

  @override
  String get deleteConfirm => 'Бұл әрекетті жоясыз ба?';

  @override
  String get saved => 'Сақталды';

  @override
  String get deleted => 'Жойылды';

  @override
  String get queued => 'Байланыс жоқ: деректер кейін жіберіледі';

  @override
  String get airTitle => 'Ауа сапасы';

  @override
  String get city => 'Қала';

  @override
  String get aqiLabel => 'Еуропалық AQI индексі';

  @override
  String get aqiGood => 'Жақсы';

  @override
  String get aqiFair => 'Қанағаттанарлық';

  @override
  String get aqiModerate => 'Орташа';

  @override
  String get aqiPoor => 'Нашар';

  @override
  String get aqiVeryPoor => 'Өте нашар';

  @override
  String get aqiExtreme => 'Аса нашар';

  @override
  String get airTipGood => 'Жаяу жүруге немесе велосипед тебуге тамаша күн.';

  @override
  String get airTipBad =>
      'Көліктің орнына қоғамдық көлікті таңдап, далада аз болған жөн.';

  @override
  String get airEmpty => 'Бұл қала бойынша қазір дерек жоқ';

  @override
  String updatedAt(String time) {
    return '$time дерегі';
  }

  @override
  String get airSource => 'Дереккөз: Open-Meteo, CAMS';

  @override
  String get editProfile => 'Профильді өңдеу';

  @override
  String get about => 'Өзім туралы';

  @override
  String get weekGoalField => 'Апталық мақсат, ұпай';

  @override
  String get goalRange => '10 мен 1000 арасындағы сан';

  @override
  String get settings => 'Баптаулар';

  @override
  String get language => 'Тіл';

  @override
  String get theme => 'Тақырып';

  @override
  String get themeSystem => 'Жүйе';

  @override
  String get themeLight => 'Жарық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get notifications => 'Хабарландырулар';

  @override
  String get notifOn => 'Рұқсат етілген';

  @override
  String get notifOff => 'Өшірулі. Телефон баптауларынан рұқсат беріңіз';

  @override
  String get notifToken => 'Құрылғы токені';

  @override
  String get copied => 'Көшірілді';

  @override
  String get open => 'Ашу';
}
