import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

/// User Provider
/// Manages users state, loading, and pagination with lazy loading
class UserProvider with ChangeNotifier {
  final ApiService _apiService;
  final StorageService _storageService;

  UserProvider({
    required ApiService apiService,
    required StorageService storageService,
  }) : _apiService = apiService,
       _storageService = storageService;

  // ==================== State ====================

  List<UserModel> _users = [];
  List<UserModel> _filteredUsers = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _errorMessage;
  int _currentPage = 1;
  bool _hasMore = true;
  String _searchQuery = '';

  // ==================== Getters ====================

  List<UserModel> get users => _filteredUsers;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get errorMessage => _errorMessage;
  bool get hasMore => _hasMore;
  int get currentPage => _currentPage;
  String get searchQuery => _searchQuery;

  /// Get non-blocked users
  List<UserModel> get nonBlockedUsers {
    final blockedIds = _storageService.getBlockedUserIds();
    return _filteredUsers
        .where((user) => !blockedIds.contains(user.id))
        .toList();
  }

  // ==================== Methods ====================

  /// Fetch initial users
  Future<void> fetchUsers() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();

    try {
      final response = await _apiService.fetchUsers(_currentPage);
      _users = response.users;
      _hasMore = response.hasMore;
      _filterUsers();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load more users (pagination with lazy loading)
  Future<void> loadMoreUsers() async {
    if (_isLoadingMore || !_hasMore || _isLoading) return;

    _isLoadingMore = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentPage++;
      final response = await _apiService.fetchUsers(_currentPage);
      _users.addAll(response.users);
      _hasMore = response.hasMore;
      _filterUsers();
      _isLoadingMore = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _currentPage--; // Revert page increment on error
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  /// Search users
  void searchUsers(String query) {
    _searchQuery = query.trim().toLowerCase();
    _filterUsers();
    notifyListeners();
  }

  /// Filter users based on search query and blocked status
  void _filterUsers() {
    if (_searchQuery.isEmpty) {
      _filteredUsers = List.from(_users);
    } else {
      _filteredUsers = _users.where((user) {
        final fullName = user.fullName.toLowerCase();
        final email = user.email.toLowerCase();
        return fullName.contains(_searchQuery) || email.contains(_searchQuery);
      }).toList();
    }
  }

  /// Refresh users (pull to refresh)
  Future<void> refreshUsers() async {
    _currentPage = 1;
    _hasMore = true;
    await fetchUsers();
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Update after block/unblock action
  void updateAfterBlockAction() {
    notifyListeners();
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
