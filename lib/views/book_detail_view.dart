import 'package:flutter/material.dart';
import '../models/book.dart';

// halaman detail buku - menampilkan info lengkap
class BookDetailView extends StatelessWidget {
  final Book book;

  const BookDetailView({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Buku')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover
            _coverSection(),
            // info buku
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // judul
                  Text(
                    book.title,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // author
                  Row(
                    children: [
                      const Icon(Icons.person, size: 20, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          book.getAuthorsString(),
                          style: const TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // metadata card
                  _metadataCard(),
                  // subjects kalo ada
                  if (book.subject != null && book.subject!.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    _subjectsSection(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // cover image full width
  Widget _coverSection() {
    final url = book.getCoverUrl(size: 'L');
    const h = 400.0;

    return Container(
      width: double.infinity,
      height: h,
      color: Colors.grey[300],
      child: url != null
          ? Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (_, err, stack) => _placeholder(),
              // loading spinner
              frameBuilder: (ctx, child, frame, wasSync) {
                if (wasSync || frame != null) return child;
                return Container(
                  width: double.infinity, height: h,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            )
          : _placeholder(),
    );
  }

  Widget _placeholder() {
    return Image.asset('assets/empty.jpg', fit: BoxFit.cover);
  }

  // card buat info tahun terbit, edisi, dll
  Widget _metadataCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (book.firstPublishYear != null)
              _infoRow('Tahun Terbit', '${book.firstPublishYear}'),
            if (book.editionCount != null) ...[
              const Divider(),
              _infoRow('Edisi', '${book.editionCount}'),
            ],
            const Divider(),
            _infoRow('Kode Buku', book.key),
          ],
        ),
      ),
    );
  }

  // row label - value
  Widget _infoRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Flexible(
            child: Text(
              val,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // section subjek buku
  Widget _subjectsSection() {
    // limit 20 aja biar ga terlalu panjang
    final items = book.subject!.take(20).toList();
    final sisanya = book.subject!.length - 20;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Subjek', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: items.map((s) => Chip(
            label: Text(s, style: const TextStyle(fontSize: 12)),
            backgroundColor: Colors.blue[100],
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          )).toList(),
        ),
        // kalo lebih dari 20, tampilkan sisa nya
        if (sisanya > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              '+$sisanya subjek lainnya',
              style: TextStyle(fontSize: 12, color: Colors.grey[600], fontStyle: FontStyle.italic),
            ),
          ),
      ],
    );
  }
}
