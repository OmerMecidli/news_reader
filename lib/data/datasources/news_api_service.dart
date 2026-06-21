import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/news_response_model.dart';

part 'news_api_service.g.dart';

@RestApi(baseUrl: "https://newsapi.org/v2/")
abstract class NewsApiService {
  factory NewsApiService(Dio dio, {String baseUrl}) = _NewsApiService;

  @GET("/top-headlines")
  Future<NewsResponseModel> getTopHeadlines(
    @Query("country") String country,
    @Query("apiKey") String apiKey,
    @Query("category") String? category,
  );

  @GET("/everything")
  Future<NewsResponseModel> searchArticles(
    @Query("q") String query,
    @Query("apiKey") String apiKey,
  );
}
