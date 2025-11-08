import 'package:flutter/material.dart';
import 'package:test_app/screens/all_products.dart';
import 'package:test_app/main.dart';

class AppNavigationDrawer  extends StatelessWidget {
  const AppNavigationDrawer ({super.key});

  @override
  Widget build(BuildContext context) => Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            buildHeader(context),
            buildMenuItems(context),
          ],
        ),
      );

  Widget buildHeader(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        color: Colors.blue,
        child: const Text(
          "Menu",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      );

  Widget buildMenuItems(BuildContext context) => Column(
        children: [
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text("Home"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyApp()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.production_quantity_limits),
            title: const Text("Products"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AllProducts()),
              );
            },
          ),
        ],
      );
}
