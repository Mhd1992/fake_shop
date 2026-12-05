import 'package:fake_shop/feature/post/data/entities/post_entity.dart';

import '../repositories/post_repository.dart';

class GetAllPostAction {
  final PostRepository repository;

  GetAllPostAction({required this.repository});

  Future<List<PostEntity>> call() async => repository.getAllPost();
}
