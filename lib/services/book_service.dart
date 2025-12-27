import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/book.dart';
import '../utils/constants.dart';
import '../utils/exceptions.dart';

// service buat fetch data buku dari openlibrary api
class BookService {
  final String baseUrl;
  final http.Client _client;

  BookService({
    this.baseUrl = AppConstants.apiBaseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client();

  // fetch list buku berdasarkan subject
  Future<List<Book>> fetchBooks({
    String subject = AppConstants.defaultSubject,
    int limit = AppConstants.defaultLimit,
  }) async {
    final url = '$baseUrl${AppConstants.subjectsEndpoint}/$subject.json?limit=$limit';
    
    try {
      final resp = await _client.get(Uri.parse(url)).timeout(
        AppConstants.apiTimeout,
        onTimeout: () => throw TimeoutException('Timeout, ${AppConstants.apiTimeout.inSeconds}s'),
      );

      // sukses
      if (resp.statusCode == 200) {
        return _parseResponse(resp.body, subject);
      }

      // handle error berdasarkan status code
      _handleHttpError(resp.statusCode, subject);
    } on SocketException catch (e) {
      throw NetworkException('tidak ada internet', originalError: e);
    } on TimeoutException {
      rethrow;
    } on AppException {
      rethrow;
    } catch (e) {
      throw ApiException('ada error: ${e.toString()}', originalError: e);
    }
  }

  // parse json response jadi list book
  List<Book> _parseResponse(String body, String subject) {
    try {
      final json = jsonDecode(body);
      return BooksResponse.fromJson(json).works;
    } on FormatException catch (e) {
      throw DataException('format json tidak valid', originalError: e);
    } catch (e) {
      throw DataException('gagal parse data buku', originalError: e);
    }
  }

  // handle http error codes
  Never _handleHttpError(int code, String subject) {
    switch (code) {
      case 404:
        throw NotFoundException('subject "$subject" ga ketemu');
      case 400:
        throw BadRequestException('request nya salah');
      case 401:
      case 403:
        throw AuthException('akses ditolak', statusCode: code);
      default:
        if (code >= 500) {
          throw ServerException('server error', statusCode: code);
        }
        throw ApiException('gagal load buku', statusCode: code);
    }
  }

  void dispose() => _client.close();
}
