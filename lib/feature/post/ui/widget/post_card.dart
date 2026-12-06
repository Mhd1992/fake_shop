
import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String? title;
  final String? description;
  final Widget? footer;

  const PostCard({
    super.key,
    this.title,
    this.description,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              title ?? 'No title',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            // Body
            Text(
              description ?? 'No description available',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            // Footer (optional)
            if (footer != null) ...[
              const SizedBox(height: 16),
              const Divider(),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}
