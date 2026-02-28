import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
}

class ApiClient {
  static Future<dynamic> get(String endpoint) async {
    try {
      final response = await http
          .get(Uri.parse('${AppConstants.baseUrl}$endpoint'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return jsonDecode(utf8.decode(response.bodyBytes));
      } else {
        throw NetworkException('خطأ في الخادم: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkException('لا يوجد اتصال بالإنترنت');
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('حدث خطأ غير متوقع');
    }
  }
}
