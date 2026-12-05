import 'package:flutter_riverpod/legacy.dart';

final isDeletingProvider = StateProvider<bool>((ref) => false);

final selectedIdsProvider = StateProvider<Set<int>>(
      (ref) => <int>{},
);