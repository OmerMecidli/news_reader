import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class SearchArticles implements UseCase<List<Article>, String> {
  final NewsRepository repository;

  SearchArticles(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(String query) async {
    return await repository.searchArticles(query);
  }
}
