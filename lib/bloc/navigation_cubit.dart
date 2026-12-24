import 'package:flutter_bloc/flutter_bloc.dart';

enum AppTab {
  home,
  actions,
  air,
  profile;

  /// Вкладка из данных push-уведомления, например {"tab": "air"}.
  static AppTab fromName(Object? name) =>
      values.firstWhere((tab) => tab.name == name, orElse: () => home);
}

class NavigationCubit extends Cubit<AppTab> {
  NavigationCubit() : super(AppTab.home);

  void select(AppTab tab) => emit(tab);
}
