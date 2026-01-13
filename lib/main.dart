import 'package:flutter/material.dart';

// 1. Import semua file praktikum yang akan dinavigasikan
import 'praktikum2_1_mediaquery.dart';
import 'praktikum2_2_responsive_row_column.dart';
import 'praktikum2_3_layoutbuilder.dart';
import 'praktikum2_4_grid_adaptive.dart';
import 'praktikum2_5_mini_project_responsive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // 2. Arahkan 'home' ke halaman navigasi yang baru kita buat
      home: PraktikumHomePage(),
    );
  }
}

// 3. Widget baru untuk halaman utama yang berisi tombol navigasi
class PraktikumHomePage extends StatelessWidget {
  const PraktikumHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Praktikum'),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Tombol untuk Praktikum 2.1
          ElevatedButton(
            child: const Text('2.1 - MediaQuery'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Praktikum21MediaQuery()),
              );
            },
          ),
          const SizedBox(height: 12), // Memberi jarak antar tombol

          // Tombol untuk Praktikum 2.2
          ElevatedButton(
            child: const Text('2.2 - Responsif Dasar (Row/Column)'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Praktikum22Responsive()),
              );
            },
          ),
          const SizedBox(height: 12),

          // Tombol untuk Praktikum 2.3
          ElevatedButton(
            child: const Text('2.3 - LayoutBuilder'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Praktikum23LayoutBuilder()),
              );
            },
          ),
          const SizedBox(height: 12),

          // Tombol untuk Praktikum 2.4
          ElevatedButton(
            child: const Text('2.4 - Grid Adaptif'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Praktikum24GridAdaptive()),
              );
            },
          ),
          const SizedBox(height: 12),

          // Tombol untuk Praktikum 2.5
          ElevatedButton(
            child: const Text('2.5 - Mini Project Responsif'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Praktikum25MiniProject()),
              );
            },
          ),
        ],
      ),
    );
  }
}