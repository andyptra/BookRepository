import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/book_viewmodel.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'book_detail_view.dart';

// halaman utama - list buku dari openlibrary
class BookListView extends StatefulWidget {
  const BookListView({super.key});

  @override
  State<BookListView> createState() => _BookListViewState();
}

class _BookListViewState extends State<BookListView> {
  @override
  void initState() {
    super.initState();
    // fetch data pas pertama kali buka halaman
    // menggunakan addPostFrameCallback biar context udah available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookViewModel>().fetchBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Buku'), elevation: 2),
      body: Consumer<BookViewModel>(
        builder: (ctx, vm, _) {
          // loading state
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // error state - tampilkan pesan error dan tombol retry
          if (vm.hasError) {
            return _errorWidget(vm);
          }

          // empty state
          if (vm.books.isEmpty) {
            return _emptyWidget();
          }

          // success - tampilkan list buku
          return _bookList(vm);
        },
      ),
    );
  }

  // widget error dengan tombol coba lagi
  Widget _errorWidget(BookViewModel vm) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            vm.errorMessage ?? 'Terjadi kesalahan',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => vm.fetchBooks(),
            icon: const Icon(Icons.refresh),
            label: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  // tampilan kalo belum ada buku
  Widget _emptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.book_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Tidak ada buku tersedia',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // list buku dengan pull to refresh
  Widget _bookList(BookViewModel vm) {
    return RefreshIndicator(
      onRefresh: () => vm.fetchBooks(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vm.books.length,
        itemBuilder: (ctx, i) {
          final buku = vm.books[i];
          return BookCard(
            book: buku,
            onTap: () => _goToDetail(buku),
          );
        },
      ),
    );
  }

  // navigate ke detail buku
  void _goToDetail(Book b) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BookDetailView(book: b)),
    );
  }
}
