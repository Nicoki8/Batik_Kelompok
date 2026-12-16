import 'package:flutter/material.dart';
import '../models/Batik.dart';
import '../models/article.dart';
import '../widgets/batik_widgets.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<String> onDaerah;
  const HomeScreen({super.key, required this.onDaerah});

  @override
  Widget build(BuildContext context) {
    final judul = Theme.of(context).textTheme.titleLarge;
    return ListView(padding: const EdgeInsets.all(16), children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 170,
          child: Stack(fit: StackFit.expand, children: [
            GambarMotif(daftarBatik[2]),
            const Center(child: Card(child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Kenali Batik Indonesia'),
            ))),
          ]),
        ),
      ),
      const SizedBox(height: 16),
      Text('Kategori Daerah', style: judul),
      Wrap(spacing: 8, children: [
        for (final d in daftarDaerah)
          ActionChip(label: Text(d), onPressed: () => onDaerah(d)),
      ]),
      const SizedBox(height: 16),
      Text('Motif Populer', style: judul),
      const SizedBox(height: 8),
      BatikGrid(daftarBatik.where((b) => b.populer).toList()),
      const SizedBox(height: 16),
      Text('Edukasi', style: judul),
      for (final a in daftarArtikel)
        ExpansionTile(title: Text(a.judul), children: [
          Padding(padding: const EdgeInsets.all(16), child: Text(a.isi)),
        ]),
    ]);
  }
}
