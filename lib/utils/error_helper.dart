import 'dart:io';
import 'exceptions.dart';

// helper buat convert error jadi pesan yg bisa ditampilkan ke user
class ErrorHelper {
  
  static String getErrorMessage(dynamic err) {
    // cek custom exception dulu
    if (err is NetworkException) return '🌐 Koneksi terputus\nPastikan Anda terhubung dengan internet';
    if (err is TimeoutException) return '⏱️ Koneksi timeout\nJaringan terlalu lambat, silakan coba lagi';
    if (err is ServerException) return '🔧 Server sedang bermasalah\nSilakan coba beberapa saat lagi';
    if (err is NotFoundException) return '📭 Data tidak ditemukan\nMohon maaf, data yang Anda cari tidak tersedia';
    if (err is BadRequestException) return '⚠️ Permintaan tidak valid\nTerjadi kesalahan dalam permintaan data';
    if (err is AuthException) return '🔒 Akses ditolak\nAnda tidak memiliki izin untuk mengakses data ini';
    if (err is DataException) return '📄 Format data tidak valid\nTerjadi kesalahan saat memproses data';
    if (err is ApiException) return '❌ Terjadi kesalahan API\nSilakan coba lagi nanti';

    // fallback: cek dari string error
    var errStr = err.toString().toLowerCase();

    // network issues
    if (err is SocketException || errStr.contains('socketexception') || 
        errStr.contains('network') || errStr.contains('failed host lookup')) {
      return '🌐 Koneksi terputus\nPastikan Anda terhubung dengan internet';
    }

    // timeout
    if (errStr.contains('timeout') || errStr.contains('timed out')) {
      return '⏱️ Koneksi timeout\nJaringan terlalu lambat, silakan coba lagi';
    }

    // http status codes
    if (errStr.contains('404')) return '📭 Data tidak ditemukan\nMohon maaf, data yang Anda cari tidak tersedia';
    if (errStr.contains('500') || errStr.contains('502') || errStr.contains('503')) {
      return '🔧 Server sedang bermasalah\nSilakan coba beberapa saat lagi';
    }
    if (errStr.contains('400')) return '⚠️ Permintaan tidak valid\nTerjadi kesalahan dalam permintaan data';
    if (errStr.contains('401') || errStr.contains('403')) return '🔒 Akses ditolak\nAnda tidak memiliki izin untuk mengakses data ini';
    
    // parsing
    if (errStr.contains('formatexception') || errStr.contains('json') || errStr.contains('parse')) {
      return '📄 Format data tidak valid\nTerjadi kesalahan saat memproses data';
    }

    return '❌ Terjadi kesalahan\nSilakan coba lagi nanti';
  }

  static String getErrorTitle(dynamic err) {
    if (err is NetworkException) return 'Tidak Ada Koneksi';
    if (err is TimeoutException) return 'Koneksi Timeout';
    if (err is ServerException) return 'Server Error';
    if (err is NotFoundException) return 'Data Tidak Ditemukan';
    if (err is BadRequestException) return 'Permintaan Tidak Valid';
    if (err is AuthException) return 'Akses Ditolak';
    if (err is DataException) return 'Data Tidak Valid';
    if (err is ApiException) return 'Error API';

    var errStr = err.toString().toLowerCase();

    if (err is SocketException || errStr.contains('socketexception') || errStr.contains('network')) {
      return 'Tidak Ada Koneksi';
    }
    if (errStr.contains('timeout')) return 'Koneksi Timeout';
    if (errStr.contains('404')) return 'Data Tidak Ditemukan';
    if (errStr.contains('500') || errStr.contains('502') || errStr.contains('503')) return 'Server Error';
    if (errStr.contains('400')) return 'Permintaan Tidak Valid';
    if (errStr.contains('401') || errStr.contains('403')) return 'Akses Ditolak';

    return 'Terjadi Kesalahan';
  }

  // cek apakah error bisa di-retry
  static bool isRecoverable(dynamic err) {
    if (err is NetworkException || err is TimeoutException || err is ServerException) {
      return true;
    }
    var str = err.toString().toLowerCase();
    return str.contains('timeout') || str.contains('network') || str.contains('500');
  }
}
