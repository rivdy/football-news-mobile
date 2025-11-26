<<<<<<< HEAD
// lib/widgets/left_drawer.dart
=======
>>>>>>> 8156033 (Tutorial 9)
import 'package:flutter/material.dart';
import 'package:football_news/screens/menu.dart';
import 'package:football_news/screens/newslist_form.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
<<<<<<< HEAD
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.indigo),
            child: Column(
              children: const [
=======
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              children: [
>>>>>>> 8156033 (Tutorial 9)
                Text(
                  'Football News',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
<<<<<<< HEAD
                Padding(padding: EdgeInsets.all(10)),
                Text(
                  "Seluruh berita sepak bola terkini di sini!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.white),
=======
                SizedBox(height: 10),
                Text(
                  "Seluruh berita sepak bola terkini di sini!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.normal,
                  ),
>>>>>>> 8156033 (Tutorial 9)
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacement(
                context,
<<<<<<< HEAD
                MaterialPageRoute(builder: (context) => MyHomePage()),
=======
                MaterialPageRoute(builder: (_) => const MyHomePage()),
>>>>>>> 8156033 (Tutorial 9)
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.post_add),
            title: const Text('Add News'),
            onTap: () {
              Navigator.pushReplacement(
                context,
<<<<<<< HEAD
                MaterialPageRoute(builder: (context) => const NewsFormPage()),
=======
                MaterialPageRoute(builder: (_) => const NewsFormPage()),
>>>>>>> 8156033 (Tutorial 9)
              );
            },
          ),
        ],
      ),
    );
  }
}
