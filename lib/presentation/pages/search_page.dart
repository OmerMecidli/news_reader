import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../cubit/news_cubit.dart';
import '../cubit/news_state.dart';
import '../../core/di/injection_container.dart';
import '../widgets/news_card_small.dart';
import '../widgets/empty_state_view.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<NewsCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(22),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search news...',
                    border: InputBorder.none,
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    hintStyle: GoogleFonts.inter(color: Colors.grey),
                  ),
                  style: GoogleFonts.inter(color: Colors.black87, fontWeight: FontWeight.w500),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (query) {
                    if (query.isNotEmpty) {
                      context.read<NewsCubit>().search(query);
                    }
                  },
                ),
              ),
            ),
            body: BlocBuilder<NewsCubit, NewsState>(
              builder: (context, state) {
                if (state is NewsInitial) {
                  return const EmptyStateView(
                    icon: Icons.search_rounded,
                    message: 'Type something to search',
                  );
                } else if (state is NewsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is NewsLoaded) {
                  if (state.articles.isEmpty) {
                    return const EmptyStateView(
                      icon: Icons.sentiment_dissatisfied,
                      message: 'No articles found',
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.articles.length,
                    itemBuilder: (context, index) {
                      final article = state.articles[index];
                      return NewsCardSmall(article: article);
                    },
                  );
                } else if (state is NewsError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: GoogleFonts.inter(color: Colors.red),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          );
        },
      ),
    );
  }
}
