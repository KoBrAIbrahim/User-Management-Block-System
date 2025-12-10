import 'user_model.dart';

/// API Response Model for paginated users
class UsersResponse {
  final int page;
  final int perPage;
  final int total;
  final int totalPages;
  final List<UserModel> users;

  const UsersResponse({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
    required this.users,
  });

  /// Check if there are more pages
  bool get hasMore => page < totalPages;

  /// Create from JSON
  factory UsersResponse.fromJson(Map<String, dynamic> json) {
    return UsersResponse(
      page: json['page'] as int,
      perPage: json['per_page'] as int,
      total: json['total'] as int,
      totalPages: json['total_pages'] as int,
      users: (json['data'] as List<dynamic>)
          .map((user) => UserModel.fromJson(user as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'per_page': perPage,
      'total': total,
      'total_pages': totalPages,
      'data': users.map((user) => user.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'UsersResponse(page: $page, perPage: $perPage, total: $total, totalPages: $totalPages, users: ${users.length})';
  }
}
