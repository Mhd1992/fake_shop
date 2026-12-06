
import '../entities/post_entity.dart';
import '../repositories/post_repository.dart';

class GetAllPostAction {
  final PostRepository repository;

  GetAllPostAction({required this.repository});

  Future<List<PostEntity>> call()  => repository.getAllPost();
}
