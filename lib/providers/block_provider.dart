import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

/// Block Provider
/// Manages blocked users state and operations
class BlockProvider with ChangeNotifier {
  final StorageService _storageService;

  BlockProvider({required StorageService storageService})
    : _storageService = storageService {
    _loadBlockedUsers();
  }

  // ==================== State ====================

  Set<int> _blockedUserIds = {};
  bool _isLoading = false;

  // ==================== Getters ====================

  Set<int> get blockedUserIds => Set.unmodifiable(_blockedUserIds);
  bool get isLoading => _isLoading;
  int get blockedUsersCount => _blockedUserIds.length;

  /// Check if user is blocked
  bool isBlocked(int userId) {
    return _blockedUserIds.contains(userId);
  }

  // ==================== Methods ====================

  /// Load blocked users from storage
  void _loadBlockedUsers() {
    _blockedUserIds = _storageService.getBlockedUserIds();
    notifyListeners();
  }

  /// Block a user
  Future<bool> blockUser(int userId) async {
    if (_blockedUserIds.contains(userId)) {
      return false; // Already blocked
    }

    _isLoading = true;
    notifyListeners();

    try {
      final success = await _storageService.blockUser(userId);
      if (success) {
        _blockedUserIds.add(userId);
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Unblock a user
  Future<bool> unblockUser(int userId) async {
    if (!_blockedUserIds.contains(userId)) {
      return false; // Not blocked
    }

    _isLoading = true;
    notifyListeners();

    try {
      final success = await _storageService.unblockUser(userId);
      if (success) {
        _blockedUserIds.remove(userId);
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Clear all blocked users
  Future<bool> clearAllBlocked() async {
    _isLoading = true;
    notifyListeners();

    try {
      final success = await _storageService.clearBlockedUsers();
      if (success) {
        _blockedUserIds.clear();
      }
      _isLoading = false;
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Get blocked users from a list of users
  List<UserModel> getBlockedUsers(List<UserModel> allUsers) {
    return allUsers.where((user) => _blockedUserIds.contains(user.id)).toList();
  }
}
