import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/firestore_service.dart';

class DetailScreen extends StatefulWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFav = false;
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _checkFav();
  }

  Future<void> _checkFav() async {
    final fav = await FirestoreService.isFavorite(widget.article.id);
    if (mounted) setState(() {_isFav = fav; _checking = false;});
  }

  Future<void> _toggleFav() async {
    final a = widget.article;
    if (_isFav) {
      await FirestoreService.removeFavorite(a.id);
    } else {
      await FirestoreService.addFavorite(
          a.id, a.title, a.imageUrl, a.newsSite, a.summary);
    }
    if (mounted) setState(() => _isFav = !_isFav);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFav ? 'Ditambahkan ke Favorit' : 'Dihapus dari Favorit'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.article;
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFF0A0E21),
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              _checking
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2),
                    )
                  : IconButton(
                      icon: Icon(
                        _isFav ? Icons.favorite : Icons.favorite_border,
                        color: _isFav ? Colors.red : Colors.white,
                        size: 28,
                      ),
                      onPressed: _toggleFav,
                    ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: a.imageUrl.isNotEmpty
                  ? Image.network(
                      a.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFF1D1E33),
                        child: const Icon(Icons.image_not_supported,
                            size: 80, color: Colors.grey),
                      ),
                    )
                  : Container(color: const Color(0xFF1D1E33)),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      a.newsSite,
                      style: const TextStyle(
                          color: Colors.blueAccent, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    a.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    a.publishedAt.length > 10
                        ? a.publishedAt.substring(0, 10)
                        : a.publishedAt,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const Divider(color: Colors.grey, height: 32),
                  Text(
                    a.summary,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
