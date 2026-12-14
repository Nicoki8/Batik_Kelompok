
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: FavoriteService.ids,
    builder: (context, ids, _) {
      final data = daftarBatik.where((b) => ids.contains(b.id)).toList();
      if (data.isEmpty) return const Center(child: Text('Belum ada favorit.'));
      return ListView(padding: const EdgeInsets.all(16), children: [BatikGrid(data)]);
    },
  );
}