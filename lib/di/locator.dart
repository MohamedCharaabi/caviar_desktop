import 'package:cavair_descktop/data/remote/rest_client.dart';
import 'package:cavair_descktop/di/locator.config.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
)
void initLocator() {
  final dio = Dio();
  getIt
    ..registerLazySingleton<RestClient>(() => RestClient(dio))
    ..init();
}
