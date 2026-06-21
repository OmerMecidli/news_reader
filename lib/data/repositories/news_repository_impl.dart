import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_api_service.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsApiService apiService;

  NewsRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, List<Article>>> getTopHeadlines({String? category, String country = 'us'}) async {
    try {
      final apiKey = dotenv.env['NEWS_API_KEY'] ?? '';
      final response = await apiService.getTopHeadlines(country, apiKey, category);
      return Right(response.articles);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.receiveTimeout) {
        return const Left(NetworkFailure('Connection timed out'));
      }
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Article>>> searchArticles(String query) async {
    try {
      final apiKey = dotenv.env['NEWS_API_KEY'] ?? '';
      final response = await apiService.searchArticles(query, apiKey);
      return Right(response.articles);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.receiveTimeout) {
        return const Left(NetworkFailure('Connection timed out'));
      }
      return Left(ServerFailure(e.message ?? 'Server error occurred'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
