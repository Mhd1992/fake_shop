import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/ui_provider.dart';

class FavoriteButton extends ConsumerWidget {
  final int postId;

  const FavoriteButton({
    super.key,
    required this.postId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      isSelectedFavProvider(postId),
    );

    return IconButton(
      onPressed: () {
        ref.read(
          isSelectedFavProvider(postId).notifier,
        ).state = !isFavorite;
      },
      icon: Icon(
        Icons.favorite,
        color: isFavorite ? Colors.red : Colors.grey,
      ),
    );
  }
}