import 'package:fake_shop/feature/post/data/data_source/post_remote_data_source_impl.dart';
import 'package:fake_shop/feature/post/data/dto/post_dto.dart';
import 'package:fake_shop/feature/post/domain/entities/post_entity.dart';
import 'package:fake_shop/feature/post/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSourceImpl dataSource;

  PostRepositoryImpl({required this.dataSource});

  @override
  Future<List<PostEntity>> getAllPost() async {
    final posts = await dataSource.getAllPosts();
    return posts.map((e) => e.toEntity()).toList();
  }
}
