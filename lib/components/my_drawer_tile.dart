import 'package:flutter/material.dart';

class MyDrawerTile extends StatelessWidget {
  final String text;
  final IconData icon;
  void Function()? onTab;
  MyDrawerTile({
    super.key,
    required this.text,
    required this.icon,
    required this.onTab,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: ListTile(leading: Icon(icon), title: Text(text), onTap: onTab),
    );
  }
}
