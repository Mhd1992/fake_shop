import 'package:fake_shop/feature/post/data/entities/post_entity.dart';

abstract  class  PostRepository{
  Future<List<PostEntity>> getAllPost();
}