import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:logger/logger.dart';

class HttpService {
  final Logger logger = Logger();
  final bool enableLogging;
  late final http.Client _client;
  late final isDevelopment = true;

  HttpService({required this.enableLogging}) {
    _client = _createHttpClient();
  }

  // Crea un cliente HTTP, ignorando SSL solo en desarrollo
  http.Client _createHttpClient() {
    if (isDevelopment) {
      HttpClient httpClient = HttpClient();
      httpClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return IOClient(httpClient);
    } else {
      return http.Client();
    }
  }

  Future<http.Response> get(String url, {Map<String, String>? headers}) async {
    if (enableLogging) {
      logger.i('-> GET Request: $url');
      logger.i('-> HEADERS: $headers');
    }

    final response = await _client.get(Uri.parse(url), headers: headers);

    _logResponse(response);
    return response;
  }

  Future<http.Response> post(String url,
      {Map<String, String>? headers, dynamic body}) async {
    if (enableLogging) {
      logger.i('-> POST Request: $url');
      logger.i(headers);
      logger.i(body);
    }

    final response = await _client.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode(body),
    );

    _logResponse(response);
    return response;
  }

  void _logResponse(http.Response response) {
    if (enableLogging) {
      logger.i('-> RESPONSE: ${response.statusCode}');
      logger.i(jsonDecode(response.body));
    }
  }
}
