import 'package:flutter/material.dart';
import 'package:note_application_isar_database/components/my_change_tile.dart';
import 'package:popover/popover.dart';

class MyMemoList extends StatelessWidget {
  final String text;
  void Function()? onEditPressed;
  void Function()? onDeletePressed;

  MyMemoList({
    super.key,
    required this.text,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(left: 25, right: 25, bottom: 10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            title: Text(text),

            trailing: Builder(
              builder: (context) => IconButton(
                onPressed: () => showPopover(
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  height: 100,
                  width: 100,
                  context: context,
                  bodyBuilder: (context) => MyChangeTile(
                    onDeleteTap: onDeletePressed,
                    onEditTap: onEditPressed,
                  ),
                ),
                icon: Icon(Icons.more_vert),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
