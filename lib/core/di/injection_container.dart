import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import '../../domain/repositories/news_repository.dart';
import '../../domain/usecases/get_top_headlines.dart';
import '../../domain/usecases/search_articles.dart';
import '../../data/datasources/news_api_service.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../presentation/cubit/news_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - News
  // Cubit
  sl.registerFactory(() => NewsCubit(getTopHeadlines: sl(), searchArticles: sl()));
  
  // Use cases
  sl.registerLazySingleton(() => GetTopHeadlines(sl()));
  sl.registerLazySingleton(() => SearchArticles(sl()));

  // Repository
  sl.registerLazySingleton<NewsRepository>(
      () => NewsRepositoryImpl(apiService: sl()));

  // Data sources
  sl.registerLazySingleton(() => NewsApiService(sl()));

  // Core
  
  // External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => GetStorage());
}
