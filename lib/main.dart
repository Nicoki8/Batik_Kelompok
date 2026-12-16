import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'catalog_screen.dart';
import 'favorite_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  String daerah = 'Semua';

  @override
  Widget build(BuildContext context) {
    final halaman = [
      HomeScreen(onDaerah: (d) => setState(() {
            daerah = d;
            index = 1;
          })),
      CatalogScreen(daerah: daerah, onDaerah: (d) => setState(() => daerah = d)),
      const FavoriteScreen(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Batik Nusantara')),
      body: halaman[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Katalog'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorit'),
        ],
      ),
    );
  }
}