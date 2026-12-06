import 'package:fake_shop/feature/post/data/api/post_api.dart';
import 'package:fake_shop/feature/post/data/data_source/post_remote_data_source.dart';
import 'package:fake_shop/feature/post/data/model/post_model.dart';
 class PostRemoteDataSourceImpl implements PostRemoteDataSource{
   final PostApi api;

   PostRemoteDataSourceImpl({required this.api});

   @override
  Future<List<PostModel>> getAllPosts() {
    return api.getPosts();
  }

}





