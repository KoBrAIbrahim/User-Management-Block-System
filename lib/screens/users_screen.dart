import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/user_provider.dart';
import '../widgets/user_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../constants/app_constants.dart';

/// Users Screen
/// Displays list of users with pagination and lazy loading
class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    // Fetch initial users
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchUsers();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// Handle scroll for lazy loading
  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final threshold = maxScroll * AppConstants.scrollThreshold;

    if (currentScroll >= threshold) {
      context.read<UserProvider>().loadMoreUsers();
    }
  }

  /// Handle search
  void _onSearchChanged(String query) {
    context.read<UserProvider>().searchUsers(query);
  }

  /// Handle refresh
  Future<void> _onRefresh() async {
    await context.read<UserProvider>().refreshUsers();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          // Search Bar
          _buildSearchBar(l10n),

          // Users List
          Expanded(
            child: Consumer<UserProvider>(
              builder: (context, userProvider, _) {
                // Initial Loading
                if (userProvider.isLoading && userProvider.users.isEmpty) {
                  return LoadingWidget(message: l10n.loading);
                }

                // Error State
                if (userProvider.errorMessage != null &&
                    userProvider.users.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          userProvider.errorMessage!,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _onRefresh,
                          icon: const Icon(Icons.refresh),
                          label: Text(l10n.retry),
                        ),
                      ],
                    ),
                  );
                }

                final users = userProvider.nonBlockedUsers;

                // Empty State
                if (users.isEmpty) {
                  return EmptyStateWidget(
                    message: userProvider.searchQuery.isEmpty
                        ? l10n.noUsers
                        : 'No users found matching "${userProvider.searchQuery}"',
                    icon: Icons.people_outline,
                    action: userProvider.searchQuery.isEmpty
                        ? ElevatedButton.icon(
                            onPressed: _onRefresh,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n.retry),
                          )
                        : null,
                  );
                }

                // Users List
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.builder(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: users.length + (userProvider.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      // Loading More Indicator
                      if (index == users.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: LoadingWidget(size: 30)),
                        );
                      }

                      // User Card
                      return UserCard(
                        user: users[index],
                        onBlockToggle: () {
                          // Refresh list after block
                          setState(() {});
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        decoration: InputDecoration(
          hintText: l10n.searchUsers,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _onSearchChanged('');
                  },
                )
              : null,
        ),
      ),
    );
  }
}
