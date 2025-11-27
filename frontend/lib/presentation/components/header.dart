import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({
    Key? key,
    required this.title,
    this.leading,
    this.trailing,
  }) : super(key: key);

  final String title;
  final Widget? leading, trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
              left: 0, child: leading != null ? leading! : const SizedBox()),
          Center(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          Positioned(
              right: 0, child: trailing != null ? trailing! : const SizedBox()),
        ],
      ),
    );
  }
}
