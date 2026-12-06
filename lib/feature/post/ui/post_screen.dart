import 'package:fake_shop/feature/post/ui/providers/providers.dart';
import 'package:fake_shop/feature/post/ui/providers/ui_provider.dart';
import 'package:fake_shop/feature/post/ui/widget/fav_button.dart';
import 'package:fake_shop/feature/post/ui/widget/post_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class PostScreen extends ConsumerStatefulWidget {
  const PostScreen({super.key});

  @override
  ConsumerState<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<PostScreen> {
  @override
  Widget build(BuildContext context) {
    final posts = ref.watch(allPostProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: posts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(error.toString())),
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final product = items[index];

            final showFavorite = index % 2 == 0;

            return PostCard(
              title: product.title,
              description: product.body,
              footer: showFavorite
                  ? FavoriteButton(postId: product.id!)
                  : const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
