import 'package:dio/dio.dart';
import 'package:fake_shop/feature/post/data/data_source/post_remote_data_source_impl.dart';
import 'package:fake_shop/feature/post/data/repostitoreies_imp/post_repositoy_impl.dart';
import 'package:fake_shop/feature/post/domain/actions/get_all_post_action.dart';
import 'package:fake_shop/feature/post/domain/entities/post_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/api/post_api.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));
});

final postsApiProvider = Provider((ref) {
  return PostApi(ref.watch(dioProvider));
});

final dataSourceProvider = Provider((ref) {
  return PostRemoteDataSourceImpl(api: ref.watch(postsApiProvider));
});

final postRepositoryProvider = Provider((ref) {
  return PostRepositoryImpl(dataSource: ref.watch(dataSourceProvider));
});

final actionProvider = Provider((ref) {
  return GetAllPostAction(repository: ref.watch(postRepositoryProvider));
});

final allPostProvider = FutureProvider<List<PostEntity>>((ref) async {
  return await ref.watch(actionProvider)();
  /// r (actionProvider)() because it's callable function
  /// it's same final action = ref.watch(actionProvider);
  /// return await action();

});
