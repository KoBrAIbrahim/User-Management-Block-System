import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/users_response.dart';
import '../models/user_model.dart';

/// API Service for User Management
/// Handles all HTTP requests to the backend API
class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch users with pagination
  ///
  /// [page] - The page number to fetch
  /// Returns [UsersResponse] containing users data
  /// Throws [ApiException] if request fails
  Future<UsersResponse> fetchUsers(int page) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}/users').replace(
        queryParameters: {
          'page': page.toString(),
          'per_page': AppConstants.pageSize.toString(),
        },
      );

      final response = await _client.get(uri).timeout(AppConstants.apiTimeout);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return UsersResponse.fromJson(jsonData);
      } else {
        throw ApiException(
          statusCode: response.statusCode,
          message: 'Failed to load users',
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(
        statusCode: 0,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Dispose resources
  /// Create a new user
  /// Note: ReqRes API doesn't actually save data, but returns the created user with an ID
  Future<UserModel> createUser(UserModel user) async {
    try {
      final response = await _client
          .post(
            Uri.parse('${AppConstants.baseUrl}/users'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(user.toJson()),
          )
          .timeout(AppConstants.apiTimeout);

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return UserModel.fromJson(data);
      } else {
        throw ApiException(
          statusCode: response.statusCode,
          message: 'Failed to create user',
        );
      }
    } on TimeoutException {
      throw const ApiException(statusCode: 0, message: 'Request timeout');
    } on SocketException {
      throw const ApiException(
        statusCode: 0,
        message: 'No internet connection',
      );
    } catch (e) {
      throw ApiException(statusCode: 0, message: e.toString());
    }
  }

  /// Update an existing user
  Future<UserModel> updateUser(UserModel user) async {
    try {
      final response = await _client
          .put(
            Uri.parse('${AppConstants.baseUrl}/users/${user.id}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(user.toJson()),
          )
          .timeout(AppConstants.apiTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return UserModel.fromJson(data);
      } else {
        throw ApiException(
          statusCode: response.statusCode,
          message: 'Failed to update user',
        );
      }
    } on TimeoutException {
      throw const ApiException(statusCode: 0, message: 'Request timeout');
    } on SocketException {
      throw const ApiException(
        statusCode: 0,
        message: 'No internet connection',
      );
    } catch (e) {
      throw ApiException(statusCode: 0, message: e.toString());
    }
  }

  void dispose() {
    _client.close();
  }
}

/// Custom exception for API errors
class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
