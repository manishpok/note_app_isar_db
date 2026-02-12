import 'package:flutter/material.dart';

class MyChangeTile extends StatelessWidget {
  void Function()? onEditTap;
  void Function()? onDeleteTap;
  MyChangeTile({super.key, required this.onEditTap, required this.onDeleteTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            //pop the box
            Navigator.pop(context);

            //edit
            onEditTap!();
          },
          child: Container(
            height: 50,
            decoration: BoxDecoration(),
            child: Center(child: Text("Edit")),
          ),
        ),
        GestureDetector(
          onTap: () {
            //pop the dialog box
            Navigator.pop(context);

            //delte the box
            onDeleteTap!();
          },
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Center(child: Text("Delete")),
          ),
        ),
      ],
    );
  }
}
