import 'dart:io';
import 'app_exception.dart';

class ErrorMapper {
  static String toUserMessage(Object error) {

    if (error is AppException) return error.message;

    if (error is SocketException) {
      return 'No internet connection. Please check your network and try again.';
    }

    final s = error.toString().toLowerCase();

    if (s.contains('timed out') || s.contains('timeout')) {
      return 'The request took too long. Please try again.';
    }
    if (s.contains('401') || s.contains('unauthorized')) {
      return 'Incorrect email or password. Please try again.';
    }
    if (s.contains('403')) {
      return 'You do not have access. Please contact support.';
    }
    if (s.contains('500') || s.contains('server')) {
      return 'We are having trouble on our side. Please try again later.';
    }

    return 'Something went wrong. Please try again.';
  }
}
