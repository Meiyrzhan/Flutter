import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'api_exception.dart';
import '../storage/secure_store.dart';

class ApiClient {
  ApiClient(
    this._client, {
    this.host = 'jsonplaceholder.typicode.com',
    SecureStore? store,
  }) : _store = store;

  factory ApiClient.live({SecureStore? store, required String host}) =>
      ApiClient(http.Client(), store: store, host: host);

  final http.Client _client;
  final String host;
  final SecureStore? _store;

  Future<Map<String, String>> get headers async => {
    'Accept': 'application/json',
    if (await _store?.readToken() case final token?)
      'Authorization': 'Bearer $token',
  };

  Future<Object?> get(Uri uri) async {
    final requestHeaders = await headers;
    final response = await _send(
      () => _client.get(uri, headers: requestHeaders),
    );
    _check(response);
    return _decode(response);
  }

  Future<Object?> post(Uri uri, Map<String, dynamic> body) async {
    final requestHeaders = await headers;
    final response = await _send(
      () => _client.post(
        uri,
        headers: {...requestHeaders, 'Content-Type': 'application/json'},
        body: jsonEncode(body),
      ),
    );
    _check(response);
    if (response.statusCode != 201) {
      throw BadResponseException('Expected 201, got ${response.statusCode}');
    }
    return _decode(response);
  }

  Future<http.Response> _send(Future<http.Response> Function() call) async {
    try {
      final response = await call().timeout(const Duration(seconds: 10));
      if (kDebugMode) {
        log(
          '${response.request?.method ?? 'HTTP'} ${response.request?.url ?? ''} '
          '${response.statusCode}',
          name: 'api',
        );
      }
      return response;
    } on SocketException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    }
  }

  void _check(http.Response response) {
    switch (response.statusCode) {
      case 401:
        throw const UnauthorizedException();
      case 404:
        throw const NotFoundException();
    }

    if (response.statusCode >= 500) {
      throw ServerException(response.statusCode);
    }
    if (response.statusCode >= 400) {
      throw BadResponseException('HTTP ${response.statusCode}');
    }
  }

  Object? _decode(http.Response response) {
    try {
      return jsonDecode(response.body);
    } on FormatException catch (error) {
      throw BadResponseException('Invalid JSON: $error');
    }
  }

  void close() => _client.close();
}
