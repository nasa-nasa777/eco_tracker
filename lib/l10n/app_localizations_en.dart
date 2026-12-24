// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'EcoTracker';

  @override
  String get tabHome => 'Home';

  @override
  String get tabActions => 'Actions';

  @override
  String get tabAir => 'Air';

  @override
  String get tabProfile => 'Profile';

  @override
  String get onboardTitle => 'Small steps for a cleaner city';

  @override
  String get onboardText =>
      'Log helpful actions, earn points and check the air in cities of Kazakhstan.';

  @override
  String get start => 'Get started';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get toSignUp => 'No account? Sign up';

  @override
  String get toSignIn => 'Already have an account? Sign in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get name => 'Name';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirm => 'Sign out of your account?';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get retry => 'Retry';

  @override
  String get fieldRequired => 'Fill in this field';

  @override
  String get emailInvalid => 'Enter a valid email';

  @override
  String get passwordShort => 'At least 6 characters';

  @override
  String get errCredentials => 'Wrong email or password';

  @override
  String get errEmailInUse => 'This email is already registered';

  @override
  String get errTooMany => 'Too many attempts. Try again later';

  @override
  String get errNetwork => 'No connection. Check your internet';

  @override
  String get errPermission => 'No access to the data';

  @override
  String get errServer => 'The server did not respond. Try again';

  @override
  String get errUnknown => 'Something went wrong. Try again';

  @override
  String greeting(String name) {
    return 'Hi, $name!';
  }

  @override
  String get weekGoal => 'Weekly goal';

  @override
  String pointsOf(int points, int goal) {
    return '$points of $goal points';
  }

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String get totalPoints => 'Total points';

  @override
  String get totalActions => 'Actions';

  @override
  String get streak => 'Day streak';

  @override
  String get achievements => 'Achievements';

  @override
  String get achFirst => 'First step';

  @override
  String get achFirstDesc => 'Log your first action';

  @override
  String get achTen => 'Ten done';

  @override
  String get achTenDesc => 'Log 10 actions';

  @override
  String get achStreak3 => 'Warming up';

  @override
  String get achStreak3Desc => '3 days in a row';

  @override
  String get achStreak7 => 'Full week';

  @override
  String get achStreak7Desc => '7 days in a row';

  @override
  String get achPoints100 => 'Hundred';

  @override
  String get achPoints100Desc => 'Earn 100 points';

  @override
  String get achPoints500 => 'Eco hero';

  @override
  String get achPoints500Desc => 'Earn 500 points';

  @override
  String get achAll => 'All-rounder';

  @override
  String get achAllDesc => 'Try every category';

  @override
  String get catTransport => 'Transport';

  @override
  String get catWaste => 'Waste';

  @override
  String get catWater => 'Water';

  @override
  String get catEnergy => 'Energy';

  @override
  String get catFood => 'Food';

  @override
  String get catNature => 'Nature';

  @override
  String get all => 'All';

  @override
  String get actionsEmpty => 'No actions yet. Add the first one!';

  @override
  String get actionsEmptyFilter => 'Nothing in this category yet';

  @override
  String get newAction => 'New action';

  @override
  String get editAction => 'Edit action';

  @override
  String get actionTitle => 'What you did';

  @override
  String get actionTitleHint => 'For example: recycled plastic';

  @override
  String get category => 'Category';

  @override
  String get quantity => 'Quantity';

  @override
  String get date => 'Date';

  @override
  String get note => 'Note';

  @override
  String pointsPlus(int n) {
    return '+$n points';
  }

  @override
  String get deleteConfirm => 'Delete this action?';

  @override
  String get saved => 'Saved';

  @override
  String get deleted => 'Deleted';

  @override
  String get queued => 'Offline: changes will sync later';

  @override
  String get airTitle => 'Air quality';

  @override
  String get city => 'City';

  @override
  String get aqiLabel => 'European AQI';

  @override
  String get aqiGood => 'Good';

  @override
  String get aqiFair => 'Fair';

  @override
  String get aqiModerate => 'Moderate';

  @override
  String get aqiPoor => 'Poor';

  @override
  String get aqiVeryPoor => 'Very poor';

  @override
  String get aqiExtreme => 'Extremely poor';

  @override
  String get airTipGood => 'A great day to walk or cycle.';

  @override
  String get airTipBad =>
      'Better take public transport instead of a car and spend less time outside.';

  @override
  String get airEmpty => 'No data for this city right now';

  @override
  String updatedAt(String time) {
    return 'Data for $time';
  }

  @override
  String get airSource => 'Source: Open-Meteo, CAMS';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get about => 'About me';

  @override
  String get weekGoalField => 'Weekly goal, points';

  @override
  String get goalRange => 'A number from 10 to 1000';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifOn => 'Allowed';

  @override
  String get notifOff => 'Off. Allow them in your phone settings';

  @override
  String get notifToken => 'Device token';

  @override
  String get copied => 'Copied';

  @override
  String get open => 'Open';
}
