import 'package:flutter/material.dart';
import 'package:note_application_isar_database/components/my_drawer_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          //sized box
          SizedBox(
            height: 240,
            child: Icon(
              Icons.note_alt,
              size: 72,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),

          //my drawer tiles
          MyDrawerTile(
            text: "Home",
            icon: Icons.home,
            onTab: () {
              Navigator.pop(context);
            },
          ),
          MyDrawerTile(
            text: "Settings",
            icon: Icons.settings,
            onTab: () {
              //push to the settings page
              Navigator.pop(context);

              //go to the settings page
              Navigator.pushNamed(context, '/setting_page');
            },
          ),
        ],
      ),
    );
  }
}
