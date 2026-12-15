import 'package:flutter/material.dart';
import '../models/Batik.dart';
import '../models/article.dart';
import '../widgets/batik_widgets.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<String> onPilihDaerah;
  final VoidCallback onLihatSemua;

  const HomeScreen({
    super.key,
    required this.onPilihDaerah,
    required this.onLihatSemua,
  });

  @override
  Widget build(BuildContext context) {
    final batikPopuler = daftarBatik.where((b) => b.populer).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              colors: [Color(0xFF1B2A4A), Color(0xFF2E436E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'KOLEKSI NUSANTARA',
                style: TextStyle(
                  color: Color(0xFFC88A36),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Jelajahi Kekayaan\nBatik Indonesia',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onLihatSemua,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC88A36),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.explore, size: 18),
                label: const Text('Mulai Menjelajah'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Daerah Batik Populer',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B2A4A),
              ),
            ),
            TextButton(
              onPressed: () => onPilihDaerah('Semua'),
              child: const Text('Lihat semua →'),
            ),
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: daftarDaerah.map((daerah) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ActionChip(
                  avatar: const Icon(Icons.location_on_outlined,
                      size: 16, color: Color(0xFFC88A36)),
                  label: Text(daerah),
                  backgroundColor: Colors.white,
                  onPressed: () => onPilihDaerah(daerah),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Batik Pilihan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B2A4A),
              ),
            ),
            TextButton(
              onPressed: onLihatSemua,
              child: const Text('Lihat semua →'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        BatikGrid(batikPopuler),
        const SizedBox(height: 24),

        const Text(
          'Edukasi Batik',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B2A4A),
          ),
        ),
        const SizedBox(height: 10),
        ...daftarArtikel.map((artikel) {
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFFAF6EE),
                child: const Icon(Icons.menu_book, color: Color(0xFFC88A36)),
              ),
              title: Text(
                artikel.judul,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B2A4A),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  artikel.isi,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artikel.judul,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B2A4A),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          artikel.isi,
                          style: const TextStyle(fontSize: 15, height: 1.6),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ],
    );
  }
}