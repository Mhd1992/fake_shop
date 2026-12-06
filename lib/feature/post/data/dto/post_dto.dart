import 'package:fake_shop/feature/post/data/model/post_model.dart';
import 'package:fake_shop/feature/post/domain/entities/post_entity.dart';

extension PostDto on PostModel {
  PostEntity toEntity() {
    return PostEntity(
      user_id: user_id,
      id: id,
      title: title,
      body: body,
    );
  }
}