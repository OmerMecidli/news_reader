import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';
import '../../core/di/injection_container.dart';
import '../widgets/news_card_large.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> _categories = ['general'];

  @override
  void initState() {
    super.initState();
    _loadCategories(initial: true);
  }

  void _loadCategories({bool initial = false}) {
    final storage = GetStorage();
    final savedCats = storage.read<List<dynamic>>('preferredCategories');
    List<String> newCats = ['general'];
    if (savedCats != null && savedCats.isNotEmpty) {
      newCats = savedCats.map((e) => e.toString()).toList();
    }
    
    if (initial) {
      _categories = newCats;
    } else {
      if (_categories.join(',') != newCats.join(',')) {
        setState(() {
          _categories = newCats;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _categories.length,
      child: Scaffold(
        appBar: AppBar(
        title: Text(
          'News Reader',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 28,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () async {
              final result = await context.push<bool>('/onboarding');
              if (result == true) {
                _loadCategories();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            onPressed: () => context.push('/bookmarks'),
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
          const SizedBox(width: 8),
        ],
        bottom: TabBar(
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.black54,
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Theme.of(context).primaryColor,
          ),
          dividerColor: Colors.transparent,
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: _categories.map((cat) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Tab(text: cat.toUpperCase()),
          )).toList(),
        ),
      ),
      body: TabBarView(
        children: _categories.map((cat) {
          return BlocProvider<NewsCubit>(
            create: (context) =>
                sl<NewsCubit>()..fetchTopHeadlines(category: cat),
            child: BlocBuilder<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is NewsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is NewsLoaded) {
                  return RefreshIndicator(
                    onRefresh: () async => context
                        .read<NewsCubit>()
                        .fetchTopHeadlines(category: cat),
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.articles.length,
                      itemBuilder: (context, index) {
                        final article = state.articles[index];
                        return NewsCardLarge(
                          article: article,
                        );
                      },
                    ),
                  );
                } else if (state is NewsError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        Text(state.message, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => context
                              .read<NewsCubit>()
                              .fetchTopHeadlines(category: cat),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          );
        }).toList(),
      ),
    ),
    );
  }
}
