<<<<<<< HEAD
// lib/screens/menu.dart
import 'package:flutter/material.dart';
import 'package:football_news/widgets/left_drawer.dart';
import 'package:football_news/widgets/news_card.dart';

=======
import 'package:flutter/material.dart';
import '../widgets/item_card.dart';
import '../widgets/left_drawer.dart';
import 'news_form_page.dart';

// --- Data tombol grid
>>>>>>> 8156033 (Tutorial 9)
class ItemHomepage {
  final String name;
  final IconData icon;
  ItemHomepage(this.name, this.icon);
}

<<<<<<< HEAD
class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final String nama = "Rivaldy Putra Rivly";
  final String npm = "2406351453";
  final String kelas = "PBP B";

  final List<ItemHomepage> items = [
    ItemHomepage("Lihat Berita", Icons.newspaper),
    ItemHomepage("Tambah Berita", Icons.add),
    ItemHomepage("Logout", Icons.logout),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Football News',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      drawer: const LeftDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InfoCard(title: 'NPM', content: npm),
                InfoCard(title: 'Nama', content: nama),
                InfoCard(title: 'Kelas', content: kelas),
              ],
            ),
            const SizedBox(height: 16.0),
            Center(
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Selamat datang di Football News',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  GridView.count(
                    primary: true,
                    padding: const EdgeInsets.all(20),
                    crossAxisSpacing: 10,
                    main_axis_spacing: 10, // jika analyzer protes, ganti ke mainAxisSpacing
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    children: items.map((ItemHomepage item) {
                      return ItemCard(item);
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String content;

=======
// --- Kartu info identitas (boleh tetap di file ini)
class InfoCard extends StatelessWidget {
  final String title;
  final String content;
>>>>>>> 8156033 (Tutorial 9)
  const InfoCard({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
<<<<<<< HEAD
      elevation: 2.0,
      child: Container(
        width: MediaQuery.of(context).size.width / 3.5,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
=======
      elevation: 2,
      child: Container(
        width: MediaQuery.of(context).size.width / 3.5,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
>>>>>>> 8156033 (Tutorial 9)
            Text(content),
          ],
        ),
      ),
    );
  }
}
<<<<<<< HEAD
=======

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Isi identitasmu
    const npm = "2406351453";
    const nama = "Rivaldy Putra Rivly";
    const kelas = "B";

    final items = [
      ItemHomepage("See Football News", Icons.newspaper),
      ItemHomepage("Add News", Icons.add),
      ItemHomepage("Logout", Icons.logout),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Football News', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: const LeftDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 3 kartu identitas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                InfoCard(title: 'NPM', content: npm),
                InfoCard(title: 'Name', content: nama),
                InfoCard(title: 'Class', content: kelas),
              ],
            ),
            const SizedBox(height: 16),
            // Grid 3 tombol
            GridView.count(
              padding: const EdgeInsets.all(20),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: items.map((e) {
                return ItemCard(
                  title: e.name,
                  icon: e.icon,
                  onTap: () {
                    if (e.name == "Add News") {
                      // dari grid pakai push (bisa back ke Home)
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NewsFormPage()),
                      );
                    } else {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(content: Text("Kamu menekan tombol ${e.name}!")),
                        );
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
>>>>>>> 8156033 (Tutorial 9)
