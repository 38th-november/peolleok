import 'package:flutter/material.dart';

class TictactoeContainer extends StatelessWidget {
  const TictactoeContainer(this.child, {super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/image_space.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(child: child),
    );
  }
}
