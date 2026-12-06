
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'feature/post/ui/post_screen.dart';
import 'feature/screen/inventory_screen.dart';




void main() {
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: PostScreen(),
      //  home: InventoryScreen(),
      ),
    ),
  );
}

