// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_project/components/biodiversity_slice.dart';

void main() {
  group('BiodiversitySlice', () {
    testWidgets('renders correctly with given icons and crossAxisCount',
        (WidgetTester tester) async {
      const widget = BiodiversitySlice(
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        crossAxisCount: 2,
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(find.byType(ImageIcon), findsOneWidget);
    });

    testWidgets('renders with default size when size is not provided',
        (WidgetTester tester) async {
      const widget = BiodiversitySlice(
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        crossAxisCount: 2,
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      final size = MediaQuery.of(tester.element(find.byType(BiodiversitySlice)))
              .size
              .width *
          0.25;
      expect(tester.getSize(find.byType(SizedBox)).width, size);
      expect(tester.getSize(find.byType(SizedBox)).height, size);
    });

    testWidgets('renders with provided size', (WidgetTester tester) async {
      const widget = BiodiversitySlice(
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        crossAxisCount: 2,
        size: 100,
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(tester.getSize(find.byType(SizedBox)).width, 100);
      expect(tester.getSize(find.byType(SizedBox)).height, 100);
    });

    testWidgets('handles empty icon list gracefully',
        (WidgetTester tester) async {
      const widget = BiodiversitySlice(
        icons: [],
        crossAxisCount: 2,
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(find.byType(ImageIcon), findsNothing);
    });

    testWidgets('applies correct spacing based on crossAxisCount',
        (WidgetTester tester) async {
      const widget = BiodiversitySlice(
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        crossAxisCount: 3,
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      final gridDelegate = tester
          .widget<GridView>(find.byType(GridView))
          .gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(gridDelegate.mainAxisSpacing, 24);
    });
  });
}
