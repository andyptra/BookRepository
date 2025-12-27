import 'package:flutter/material.dart';
import '../models/book.dart';

// card untuk nampilin info buku di list
// menggunakan InkWell biar ada ripple effect pas di tap
class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({super.key, required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // cover image
              _coverImage(),
              const SizedBox(width: 16),
              // info buku
              Expanded(child: _infoSection()),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  // cover buku dengan loading indicator
  Widget _coverImage() {
    final url = book.getCoverUrl(size: 'M');
    const w = 80.0;
    const h = 120.0;

    return Container(
      width: w, height: h,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
      child: url != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                url,
                fit: BoxFit.cover,
                // kalo error tampilkan placeholder
                errorBuilder: (ctx, err, stack) => _placeholder(),
                // frameBuilder buat loading state
                frameBuilder: (ctx, child, frame, wasSync) {
                  if (wasSync || frame != null) return child;
                  // masih loading, tampilkan spinner
                  return Container(
                    width: w, height: h,
                    color: Colors.grey[300],
                    child: const Center(
                      child: SizedBox(
                        width: 24, height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2.0),
                      ),
                    ),
                  );
                },
              ),
            )
          : _placeholder(),
    );
  }

  // placeholder icon buku
  Widget _placeholder() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        'assets/empty.jpg',
        fit: BoxFit.cover,
      ),
    );
  }

  // section info: judul, author, tahun terbit dll
  Widget _infoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // judul buku
        Text(
          book.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // nama penulis
        Text(
          book.getAuthorsString(),
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // tahun terbit (kalo ada)
        if (book.firstPublishYear != null) ...[
          const SizedBox(height: 4),
          Text(
            'Terbit: ${book.firstPublishYear}',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
        // jumlah edisi
        if (book.editionCount != null) ...[
          const SizedBox(height: 4),
          Text(
            '${book.editionCount} edisi',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ],
    );
  }
}
