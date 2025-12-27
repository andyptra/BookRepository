import '../models/book.dart';
import '../services/book_service.dart';
import '../utils/constants.dart';

// layer antara viewmodel dan service
// biar nanti gampang kalo mau ganti data source atau nambahin cache
class BookRepository {
  final BookService _svc;

  BookRepository({BookService? svc}) : _svc = svc ?? BookService();

  // ambil list buku dari api
  Future<List<Book>> getBooks({
    String subject = AppConstants.defaultSubject,
    int limit = AppConstants.defaultLimit,
  }) async {
    // TODO: implement caching kalo perlu
    return _svc.fetchBooks(subject: subject, limit: limit);
  }

  void dispose() => _svc.dispose();
}
