import 'package:flutter/material.dart';
import '../models/Batik.dart';
import '../widgets/batik_widgets.dart';

class CatalogScreen extends StatefulWidget {
  final String daerah;
  final ValueChanged<String> onDaerah;
  const CatalogScreen({super.key, required this.daerah, required this.onDaerah});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String cari = '';

  @override
  Widget build(BuildContext context) {
    final hasil = daftarBatik
        .where((b) =>
    (widget.daerah == 'Semua' || b.daerah == widget.daerah) &&
        b.nama.toLowerCase().contains(cari.trim().toLowerCase()))
        .toList();
    return ListView(padding: const EdgeInsets.all(16), children: [
      TextField(
        decoration: const InputDecoration(
            hintText: 'Cari motif', prefixIcon: Icon(Icons.search), border: OutlineInputBorder()),
        onChanged: (v) => setState(() => cari = v),
      ),
      const SizedBox(height: 8),
      Wrap(spacing: 8, children: [
        for (final d in ['Semua', ...daftarDaerah])
          ChoiceChip(
              label: Text(d),
              selected: widget.daerah == d,
              onSelected: (_) => widget.onDaerah(d)),
      ]),
      const SizedBox(height: 12),
      if (hasil.isEmpty) const Text('Motif tidak ditemukan.') else BatikGrid(hasil),
    ]);
  }
}
