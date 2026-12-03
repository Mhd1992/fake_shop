import 'package:fake_shop/feature/applications/commands/delete_product_command.dart';
import 'package:fake_shop/feature/provider/cart_repository_provider.dart';
import 'package:fake_shop/feature/provider/favorite_provider.dart';
import 'package:fake_shop/feature/provider/product_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final deleteCommandProvider = Provider(
  (ref) => DeleteProductsCommand(
    productRepository: ref.watch(productRepositoryProvider),
    cartRepository: ref.watch(cartRepositoryProvider),
    favoriteRepository: ref.watch(favoriteRepositoryProvider),
  ),
);
