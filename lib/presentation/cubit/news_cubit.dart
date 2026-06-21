import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_top_headlines.dart';
import '../../domain/usecases/search_articles.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final GetTopHeadlines getTopHeadlines;
  final SearchArticles searchArticles;

  NewsCubit({required this.getTopHeadlines, required this.searchArticles}) : super(NewsInitial());

  Future<void> fetchTopHeadlines({String? category, String country = 'us'}) async {
    emit(NewsLoading());
    final failureOrArticles = await getTopHeadlines(GetTopHeadlinesParams(category: category, country: country));
    
    failureOrArticles.fold(
      (failure) => emit(NewsError(failure.message)),
      (articles) => emit(NewsLoaded(articles)),
    );
  }

  Future<void> search(String query) async {
    emit(NewsLoading());
    final failureOrArticles = await searchArticles(query);
    
    failureOrArticles.fold(
      (failure) => emit(NewsError(failure.message)),
      (articles) => emit(NewsLoaded(articles)),
    );
  }
}
