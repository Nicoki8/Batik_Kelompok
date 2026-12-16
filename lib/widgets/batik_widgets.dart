import 'package:flutter/material.dart';
import '../main.dart';
import '../models/Batik.dart';
import '../Screens/detail_screen.dart';

class GambarMotif extends StatelessWidget {
  final Batik batik;
  const GambarMotif(this.batik, {super.key});

  @override
  Widget build(BuildContext context) => batik.gambar != null
      ? Image.asset(batik.gambar!, fit: BoxFit.cover, width: double.infinity)
      : ClipRect(child: CustomPaint(painter: PolaPainter(batik.id), child: const SizedBox.expand()));
}

class PolaPainter extends CustomPainter {
  final int jenis;
  PolaPainter(this.jenis);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(sogan, BlendMode.srcOver);
    final cat = Paint()
      ..color = emas
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (double x = 0; x < size.width + 40; x += 40) {
      for (double y = 0; y < size.height + 40; y += 40) {
        final c = Offset(x, y);
        switch (jenis % 3) {
          case 0:
            canvas.drawCircle(c, 20, cat);
            canvas.drawCircle(c, 6, cat);
          case 1:
            canvas.drawArc(Rect.fromCircle(center: c, radius: 18), 0, 3.14, false, cat);
            canvas.drawArc(Rect.fromCircle(center: c, radius: 9), 0, 3.14, false, cat);
          default:
            canvas.drawLine(c + const Offset(-14, -14), c + const Offset(14, 14), cat);
            canvas.drawLine(c + const Offset(14, -14), c + const Offset(-14, 14), cat);
        }
      }
    }
  }

  @override
  bool shouldRepaint(PolaPainter old) => old.jenis != jenis;
}

class BatikGrid extends StatelessWidget {
  final List<Batik> data;
  const BatikGrid(this.data, {super.key});

  @override
  Widget build(BuildContext context) => GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220, mainAxisExtent: 200, crossAxisSpacing: 12, mainAxisSpacing: 12),
    itemCount: data.length,
    itemBuilder: (context, i) {
      final b = data[i];
      return Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => DetailScreen(b))),
          child: Column(children: [
            Expanded(child: GambarMotif(b)),
            ListTile(
              title: Text(b.nama, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(b.asal, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ]),
        ),
      );
    },
  );
}
