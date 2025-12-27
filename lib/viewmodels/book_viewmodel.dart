import 'package:flutter/foundation.dart';
import '../models/book.dart';
import '../repositories/book_repository.dart';
import '../utils/constants.dart';
import '../utils/error_helper.dart';

// state buat UI
enum ViewState { idle, loading, error, success }

// viewmodel buat manage state list buku
// Menggunakan ChangeNotifier biar gampang notify widget pas data berubah
class BookViewModel extends ChangeNotifier {
  final BookRepository _repo;

  ViewState _state = ViewState.idle;
  List<Book> _books = [];
  Book? _selected;
  String? _errMsg;

  BookViewModel({BookRepository? repo}) : _repo = repo ?? BookRepository();

  // exposing state ke UI
  ViewState get state => _state;
  List<Book> get books => _books;
  Book? get selectedBook => _selected;
  String? get errorMessage => _errMsg;
  bool get isLoading => _state == ViewState.loading;
  bool get hasError => _state == ViewState.error;

  // fetch data dari api via repository
  Future<void> fetchBooks({
    String subject = AppConstants.defaultSubject,
    int limit = AppConstants.defaultLimit,
  }) async {
    _state = ViewState.loading;
    _errMsg = null;
    notifyListeners();

    try {
      _books = await _repo.getBooks(subject: subject, limit: limit);
      _state = ViewState.success;
    } catch (e) {
      _errMsg = ErrorHelper.getErrorMessage(e);
      _state = ViewState.error;
      debugPrint('BookViewModel error: $e'); // buat debugging
    }
    notifyListeners();
  }

  // pilih buku untuk ditampilkan detailnya
  void selectBook(Book b) {
    _selected = b;
    notifyListeners();
  }

  void clearSelection() {
    _selected = null;
    notifyListeners();
  }

  // reset semua state ke awal
  void reset() {
    _state = ViewState.idle;
    _books = [];
    _selected = null;
    _errMsg = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _repo.dispose();
    super.dispose();
  }
}
