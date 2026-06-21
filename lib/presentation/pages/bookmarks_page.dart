import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/article.dart';
import '../widgets/news_card_small.dart';

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  List<Article> _bookmarks = [];

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  void _loadBookmarks() {
    final storage = GetStorage();
    final List<dynamic> savedBookmarks = storage.read<List<dynamic>>('bookmarks') ?? [];
    setState(() {
      _bookmarks = savedBookmarks.map((e) {
        final map = Map<String, dynamic>.from(e);
        return Article(
          title: map['title'],
          description: map['description'],
          url: map['url'],
          urlToImage: map['urlToImage'],
          publishedAt: map['publishedAt'],
          content: map['content'],
          sourceName: map['sourceName'],
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bookmarks',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 24,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: _bookmarks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(Icons.bookmark_border, size: 64, color: Theme.of(context).primaryColor),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'No bookmarks yet',
                    style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Save your favorite articles to read them later.',
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _bookmarks.length,
              itemBuilder: (context, index) {
                final article = _bookmarks[index];
                return NewsCardSmall(
                  article: article,
                  onTap: () async {
                    await context.push('/article', extra: article);
                    _loadBookmarks(); // reload in case it was removed
                  },
                );
              },
            ),
    );
  }
}
