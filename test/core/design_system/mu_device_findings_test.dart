import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mulearn_app/core/design_system/design_system.dart';

/// Faults seen while testing the signed-in app on a simulator (2026-11-30).
Widget _host(Widget child) => MaterialApp(
  theme: MuThemeData.light(),
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('a bar paints its share of the track', (tester) async {
    await tester.pumpWidget(
      _host(
        const SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [MuBar(value: 0.5)],
          ),
        ),
      ),
    );

    final boxes = find.descendant(
      of: find.byType(MuBar),
      matching: find.byType(ColoredBox),
    );
    expect(tester.getSize(boxes.first), const Size(200, 6), reason: 'track');
    expect(tester.getSize(boxes.last), const Size(100, 6), reason: 'fill');
  });

  testWidgets('a photo is cut round inside the ring', (tester) async {
    await tester.pumpWidget(
      _host(
        const MuAvatar(
          name: 'QA Student',
          url: 'https://example.invalid/p.jpg',
          size: 32,
        ),
      ),
    );

    expect(
      find.ancestor(
        of: find.byType(CachedNetworkImage),
        matching: find.byType(ClipOval),
      ),
      findsOneWidget,
    );
  });

  testWidgets('poster type keeps a shadow where it crosses the discs', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        const SizedBox(
          width: 300,
          height: 150,
          child: MuGeneratedPoster(text: '30 Days of Code: November Sprint'),
        ),
      ),
    );

    final title = tester.widget<Text>(
      find.text('30 DAYS OF CODE: NOVEMBER SPRINT'),
    );
    expect(title.style!.shadows, isNotEmpty);
  });

  /// How far below the tile's top its title starts.
  Future<double> titleDrop(WidgetTester tester, int tiles) async {
    await tester.pumpWidget(
      _host(
        SizedBox(
          width: 400,
          child: MuBento(
            tiles: [
              for (var i = 0; i < tiles; i++)
                MuTile(
                  title: 'Connect $i',
                  size: MuTileSize.short,
                  category: IgCategory.creative,
                  onTap: () {},
                ),
            ],
          ),
        ),
      ),
    );
    return tester.getTopLeft(find.text('Connect 0')).dy -
        tester.getTopLeft(find.byType(MuTile).first).dy;
  }

  testWidgets('a full-width tile puts its title beside the arrow', (
    tester,
  ) async {
    expect(await titleDrop(tester, 1), lessThan(24));
  });

  testWidgets('a half-width tile keeps the arrow on its own line', (
    tester,
  ) async {
    expect(await titleDrop(tester, 2), greaterThan(40));
  });
}
