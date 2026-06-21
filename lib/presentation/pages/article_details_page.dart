import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/article.dart';
import '../../data/models/article_model.dart';
import '../widgets/font_size_bottom_sheet.dart';
import '../widgets/source_badge.dart';

class ArticleDetailsPage extends StatefulWidget {
  final Article article;

  const ArticleDetailsPage({super.key, required this.article});

  @override
  State<ArticleDetailsPage> createState() => _ArticleDetailsPageState();
}

class _ArticleDetailsPageState extends State<ArticleDetailsPage> {
  double _fontSize = 16.0;
  bool _isBookmarked = false;
  final _storage = GetStorage();

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
    _markAsRead();
  }

  void _checkBookmarkStatus() {
    List<dynamic> bookmarks = _storage.read<List<dynamic>>('bookmarks') ?? [];
    setState(() {
      _isBookmarked = bookmarks.any((b) => b['url'] == widget.article.url);
    });
  }

  void _toggleBookmark() {
    List<dynamic> bookmarks = _storage.read<List<dynamic>>('bookmarks') ?? [];
    if (_isBookmarked) {
      bookmarks.removeWhere((b) => b['url'] == widget.article.url);
    } else {
      final articleModel = ArticleModel(
        title: widget.article.title,
        description: widget.article.description,
        url: widget.article.url,
        urlToImage: widget.article.urlToImage,
        publishedAt: widget.article.publishedAt,
        content: widget.article.content,
        sourceName: widget.article.sourceName,
      );
      bookmarks.add(articleModel.toJson());
    }
    _storage.write('bookmarks', bookmarks);
    setState(() {
      _isBookmarked = !_isBookmarked;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_isBookmarked ? 'Bookmarked!' : 'Bookmark removed!')),
    );
  }

  void _markAsRead() {
    if (widget.article.url == null) return;
    List<dynamic> readArticles = _storage.read<List<dynamic>>('readArticles') ?? [];
    if (!readArticles.contains(widget.article.url)) {
      readArticles.add(widget.article.url);
      _storage.write('readArticles', readArticles);
    }
  }

  int _calculateReadingTime() {
    final text = (widget.article.content ?? '') + (widget.article.description ?? '');
    final wordCount = text.split(RegExp(r'\s+')).length;
    final time = (wordCount / 200).ceil();
    return time == 0 ? 1 : time;
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM d, yyyy • HH:mm').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: widget.article.urlToImage != null ? 350.0 : 0.0,
            pinned: true,
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(
              color: widget.article.urlToImage != null ? Colors.white : Colors.black87,
              shadows: widget.article.urlToImage != null ? [const Shadow(color: Colors.black45, blurRadius: 10)] : null,
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.text_fields),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => FontSizeBottomSheet(
                      initialFontSize: _fontSize,
                      onChanged: (value) {
                        setState(() => _fontSize = value);
                      },
                    ),
                  );
                },
              ),
              IconButton(
                icon: Icon(
                  _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: _isBookmarked ? Theme.of(context).primaryColor : null,
                ),
                onPressed: _toggleBookmark,
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {
                  if (widget.article.url != null) {
                    // ignore: deprecated_member_use
                    Share.share('Check out this article: ${widget.article.url}');
                  }
                },
              ),
            ],
            flexibleSpace: widget.article.urlToImage != null
                ? FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: widget.article.urlToImage!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(color: Colors.grey[200]),
                          errorWidget: (context, url, error) => Container(color: Colors.grey[200]),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.center,
                              colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : null,
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              transform: Matrix4.translationValues(0.0, widget.article.urlToImage != null ? -32.0 : 0.0, 0.0),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.article.urlToImage != null)
                      const SizedBox(height: 16), // Extra space below the image for better visual separation
                    Row(
                      children: [
                        SourceBadge(
                          sourceName: widget.article.sourceName,
                          backgroundColor: Theme.of(context).primaryColor,
                          textColor: Colors.white,
                        ),
                        const Spacer(),
                        const Icon(Icons.access_time, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          '${_calculateReadingTime()} min read',
                          style: GoogleFonts.inter(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.article.title ?? '',
                      style: GoogleFonts.outfit(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        letterSpacing: -0.5,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _formatDate(widget.article.publishedAt),
                      style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 32),
                    if (widget.article.description != null && widget.article.description!.isNotEmpty) ...[
                      Text(
                        widget.article.description!,
                        style: GoogleFonts.inter(
                          fontSize: _fontSize,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    Text(
                      widget.article.content ?? 'No content available.',
                      style: GoogleFonts.inter(
                        fontSize: _fontSize,
                        color: Colors.black87,
                        height: 1.8,
                      ),
                    ),
                    const SizedBox(height: 48),
                    if (widget.article.url != null)
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            context.push('/webview', extra: widget.article.url);
                          },
                          child: Text(
                            'Read Full Article',
                            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
