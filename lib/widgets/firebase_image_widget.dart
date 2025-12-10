import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firebase_storage_service.dart';

/// Firebase Image Widget
/// Displays an image from Firebase Storage by its filename
class FirebaseImageWidget extends StatelessWidget {
  final String imageName;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;

  const FirebaseImageWidget({
    super.key,
    required this.imageName,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    // If it's already a full URL (from reqres.in), use it directly
    if (imageName.startsWith('http')) {
      return Image.network(
        imageName,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return placeholder ?? _buildPlaceholder(context);
        },
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? _buildErrorWidget(context);
        },
      );
    }

    // Otherwise, fetch from Firebase Storage
    return FutureBuilder<String>(
      future: context.read<FirebaseStorageService>().getImageUrl(imageName),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return placeholder ?? _buildPlaceholder(context);
        }

        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return errorWidget ?? _buildErrorWidget(context);
        }

        return Image.network(
          snapshot.data!,
          width: width,
          height: height,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return placeholder ?? _buildPlaceholder(context);
          },
          errorBuilder: (context, error, stackTrace) {
            return errorWidget ?? _buildErrorWidget(context);
          },
        );
      },
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surface,
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surface,
      child: Icon(
        Icons.person,
        size: (width ?? 50) * 0.6,
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
      ),
    );
  }
}

/// Circular Firebase Image Widget
/// Displays a circular avatar from Firebase Storage
class CircularFirebaseImage extends StatelessWidget {
  final String imageName;
  final double radius;

  const CircularFirebaseImage({
    super.key,
    required this.imageName,
    this.radius = 25.0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: FirebaseImageWidget(
        imageName: imageName,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
      ),
    );
  }
}
