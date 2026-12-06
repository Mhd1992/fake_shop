
import 'package:flutter_riverpod/legacy.dart';

final isFavProvider = StateProvider((ref)=>false);

final isSelectedFavProvider =
StateProvider.family<bool, int>((ref, postId) => false);