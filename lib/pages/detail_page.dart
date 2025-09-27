import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/article.dart';

class DetailPage extends StatelessWidget {
  final Article article;
  const DetailPage({super.key, required this.article});

  Future<void> _openInBrowser(String url) async {
    Uri uri = Uri.parse(article.url.startsWith("http") 
    ? article.url 
    : "https://${article.url}");

    // final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "Brauzerda ochib bo‘lmadi: $url";
    }
  }

  void _shareArticle(String title, String url) {
    Share.share("$title\n\nBatafsil: $url");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(article.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => _shareArticle(article.title, article.url),
          ),
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            onPressed: () => _openInBrowser(article.url),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.urlToImage.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(article.urlToImage),
              ),
            const SizedBox(height: 16),

            // Title
            Text(
              article.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),


            if (article.description.isNotEmpty)
  Text(
    article.description,
    style: const TextStyle(fontSize: 16, color: Colors.black87),
  ),
const Divider(height: 30),

if (article.content.isNotEmpty)
  Text(
    article.content,
    style: const TextStyle(fontSize: 15, height: 1.5),
  ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Brauzerda ochish"),
                  onPressed: () => _openInBrowser(article.url),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.share),
                  label: const Text("Ulashish"),
                  onPressed: () =>
                      _shareArticle(article.title, article.url),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
