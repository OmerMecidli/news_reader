import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import 'package:equatable/equatable.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetTopHeadlinesParams extends Equatable {
  final String? category;
  final String country;

  const GetTopHeadlinesParams({this.category, this.country = 'us'});

  @override
  List<Object?> get props => [category, country];
}

class GetTopHeadlines implements UseCase<List<Article>, GetTopHeadlinesParams> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(GetTopHeadlinesParams params) async {
    return await repository.getTopHeadlines(category: params.category, country: params.country);
  }
}
