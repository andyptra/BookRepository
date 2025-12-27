// config values - ganti sesuai kebutuhan project
class AppConstants {
  AppConstants._();

  static const appName = 'Repositori Buku';

  // openlibrary config
  static const apiBaseUrl = 'https://openlibrary.org';
  static final apiTimeout = Duration(seconds: 10);
  static const defaultSubject = 'love';
  static const defaultLimit = 10;

  // endpoints
  static const subjectsEndpoint = '/subjects';
  static const coversEndpoint = 'https://covers.openlibrary.org/b/id';
  static const coverSizeMedium = 'M';
}
