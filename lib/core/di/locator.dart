import 'package:ecom/app_navigation.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<AppnavController>(() => AppnavController());
}
