import 'package:go_router/go_router.dart';
import 'package:get_storage/get_storage.dart';
import '../../domain/entities/article.dart';
import '../../presentation/pages/home_page.dart';
import '../../presentation/pages/article_details_page.dart';
import '../../presentation/pages/onboarding_page.dart';
import '../../presentation/pages/search_page.dart';
import '../../presentation/pages/webview_page.dart';
import '../../presentation/pages/bookmarks_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final storage = GetStorage();
      final isFirstTime = storage.read('isFirstTime') ?? true;
      
      if (isFirstTime && state.uri.path != '/onboarding') {
        return '/onboarding';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: '/bookmarks',
        builder: (context, state) => const BookmarksPage(),
      ),
      GoRoute(
        path: '/article',
        builder: (context, state) {
          final article = state.extra as Article;
          return ArticleDetailsPage(article: article);
        },
      ),
      GoRoute(
        path: '/webview',
        builder: (context, state) {
          final url = state.extra as String;
          return WebViewPage(url: url);
        },
      ),
    ],
  );
}
