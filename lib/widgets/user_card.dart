import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/user_model.dart';
import '../providers/block_provider.dart';
import '../providers/user_provider.dart';
import '../constants/app_constants.dart';
import '../utils/responsive_utils.dart';
import 'firebase_image_widget.dart';

/// User Card Widget
/// Displays user information in a card with block/unblock action
class UserCard extends StatelessWidget {
  final UserModel user;
  final bool isBlocked;
  final VoidCallback? onBlockToggle;

  const UserCard({
    super.key,
    required this.user,
    this.isBlocked = false,
    this.onBlockToggle,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final responsive = ResponsiveUtils(context);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        onTap: () => _showUserDetails(context),
        child: Padding(
          padding: EdgeInsets.all(responsive.padding),
          child: Row(
            children: [
              // Avatar
              _buildAvatar(context, responsive),
              SizedBox(width: responsive.padding),

              // User Info
              Expanded(child: _buildUserInfo(context, responsive)),

              // Block/Unblock Button
              _buildActionButton(context, l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context, ResponsiveUtils responsive) {
    return Hero(
      tag: 'user_avatar_${user.id}',
      child: CircularFirebaseImage(
        imageName: user.avatar,
        radius: responsive.avatarSize,
      ),
    );
  }

  Widget _buildUserInfo(BuildContext context, ResponsiveUtils responsive) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          user.fullName,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: responsive.titleFontSize,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              Icons.email_outlined,
              size: responsive.iconSize,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                user.email,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                  fontSize: responsive.bodyFontSize,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, AppLocalizations l10n) {
    return Consumer<BlockProvider>(
      builder: (context, blockProvider, _) {
        final isUserBlocked = blockProvider.isBlocked(user.id);

        return IconButton(
          onPressed: () => _handleBlockToggle(context, isUserBlocked, l10n),
          icon: Icon(
            isUserBlocked ? Icons.check_circle : Icons.block,
            color: isUserBlocked
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.primary,
          ),
          tooltip: isUserBlocked ? l10n.unblockUser : l10n.blockUser,
        );
      },
    );
  }

  void _handleBlockToggle(
    BuildContext context,
    bool currentlyBlocked,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(currentlyBlocked ? l10n.confirmUnblock : l10n.confirmBlock),
        content: Text(
          currentlyBlocked ? l10n.unblockUserMessage : l10n.blockUserMessage,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final blockProvider = context.read<BlockProvider>();
              final userProvider = context.read<UserProvider>();

              final success = currentlyBlocked
                  ? await blockProvider.unblockUser(user.id)
                  : await blockProvider.blockUser(user.id);

              if (success && context.mounted) {
                userProvider.updateAfterBlockAction();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      currentlyBlocked ? l10n.userUnblocked : l10n.userBlocked,
                    ),
                    behavior: SnackBarBehavior.floating,
                  ),
                );

                onBlockToggle?.call();
              }
            },
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }

  void _showUserDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _UserDetailsSheet(user: user),
    );
  }
}

/// User Details Bottom Sheet
class _UserDetailsSheet extends StatelessWidget {
  final UserModel user;

  const _UserDetailsSheet({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularFirebaseImage(imageName: user.avatar, radius: 50),
          const SizedBox(height: 16),
          Text(
            user.fullName,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.email_outlined,
                size: 20,
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
              const SizedBox(width: 8),
              Text(user.email, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: Text('ID: ${user.id}'),
            dense: true,
          ),
        ],
      ),
    );
  }
}
