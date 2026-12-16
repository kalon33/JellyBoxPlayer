import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';

/// Lets widget tests and screenshot tooling supply artwork without a network.
@visibleForTesting
ImageProvider Function(Uri url)? debugPodcastImageProvider;

class PodcastCover extends StatelessWidget {
  const PodcastCover({
    required this.url,
    required this.size,
    this.radius = 10,
    super.key,
  });

  final Uri? url;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final placeholder = ColoredBox(
      color: colors.card,
      child: Icon(Icons.podcasts, size: size * 0.4, color: colors.muted),
    );
    final url = this.url;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox.square(
        dimension: size,
        child: url == null
            ? placeholder
            : debugPodcastImageProvider != null
            ? Image(image: debugPodcastImageProvider!(url), fit: BoxFit.cover)
            : CachedNetworkImage(
                imageUrl: url.toString(),
                fit: BoxFit.cover,
                memCacheWidth: (size * 2).round(),
                placeholder: (_, _) => placeholder,
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}
