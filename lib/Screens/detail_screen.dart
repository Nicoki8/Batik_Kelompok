import 'package:flutter/material.dart';
import '../models/Batik.dart';
import '../services/favorite_service.dart';
import '../widgets/batik_widgets.dart';

class DetailScreen extends StatelessWidget {
  final Batik batik;
  const DetailScreen(this.batik, {super.key});

  @override
  Widget build(BuildContext context) {
    final judul = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(title: Text(batik.nama)),
      body: ListView(children: [
        SizedBox(height: 250, child: GambarMotif(batik)),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Asal: ${batik.asal} (${batik.daerah})'),
            const SizedBox(height: 16),
            Text('Filosofi & Makna', style: judul),
            const SizedBox(height: 6),
            Text(
              batik.filosofi,
              style: const TextStyle(height: 1.6),
            ),
            const SizedBox(height: 16),
            Text('Teknik Pembuatan', style: judul),
            Wrap(spacing: 8, children: [for (final t in batik.teknik) Chip(label: Text(t))]),
            const SizedBox(height: 16),
            ValueListenableBuilder(
              valueListenable: FavoriteService.ids,
              builder: (context, ids, _) {
                final suka = ids.contains(batik.id);
                return SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => FavoriteService.toggle(batik.id),
                    icon: Icon(suka ? Icons.favorite : Icons.favorite_border),
                    label: Text(suka ? 'Hapus dari Favorit' : 'Simpan ke Favorit'),
                  ),
                );
              },
            ),
          ]),
        ),
      ]),
    );
  }
}