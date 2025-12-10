import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/user_provider.dart';
import '../providers/block_provider.dart';
import '../widgets/user_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/empty_state_widget.dart';

/// Blocked Users Screen
/// Displays list of blocked users with unblock functionality
class BlockedUsersScreen extends StatelessWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Consumer2<UserProvider, BlockProvider>(
        builder: (context, userProvider, blockProvider, _) {
          // Loading State
          if (userProvider.isLoading) {
            return LoadingWidget(message: l10n.loading);
          }

          // Get blocked users
          final blockedUsers = blockProvider.getBlockedUsers(
            userProvider.users,
          );

          // Empty State
          if (blockedUsers.isEmpty) {
            return EmptyStateWidget(
              message: l10n.noBlockedUsers,
              icon: Icons.block,
            );
          }

          // Blocked Users List
          return ListView.builder(
            itemCount: blockedUsers.length,
            itemBuilder: (context, index) {
              return UserCard(
                user: blockedUsers[index],
                isBlocked: true,
                onBlockToggle: () {
                  // List will update automatically through provider
                },
              );
            },
          );
        },
      ),
    );
  }
}
