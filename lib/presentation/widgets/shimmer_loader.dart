// presentation/widgets/shimmer_loader.dart
import 'package:flutter/material.dart';

class ShimmerLoader extends StatelessWidget {
  const ShimmerLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 6,
      itemBuilder: (_, __) {
        return const ListTile(
          leading: CircleAvatar(backgroundColor: Colors.grey),
          title: SizedBox(
            height: 10,
            child: DecoratedBox(decoration: BoxDecoration(color: Colors.grey)),
          ),
          subtitle: SizedBox(
            height: 8,
            child: DecoratedBox(decoration: BoxDecoration(color: Colors.grey)),
          ),
        );
      },
    );
  }
}
