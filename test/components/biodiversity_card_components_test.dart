// All rights reserved
// Monikode Mobile Solutions and Draw Your Fight
// Created by MoniK on 2024.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:industry_project/components/biodiversity_card.dart';
import 'package:industry_project/views/biodiversity_detail_page.dart';

void main() {
  group('BiodiversityCard', () {
    testWidgets('renders correctly with given data',
        (WidgetTester tester) async {
      const widget = BiodiversityCard(
        title: 'Test Title',
        description: 'Test Description',
        numberOfPlant: 10,
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        mostPlanted: [
          {'Plant A': 5}
        ],
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(find.text('TEST TITLE'), findsOneWidget);
      expect(find.text('10 plants'), findsOneWidget);
    });

    testWidgets('navigates to BiodiversityDetailPage on tap',
        (WidgetTester tester) async {
      const widget = BiodiversityCard(
        title: 'Test Title',
        description: 'Test Description',
        numberOfPlant: 10,
        icons: [ImageIcon(AssetImage('assets/icons/Acacia.png'))],
        mostPlanted: [
          {'Plant A': 5}
        ],
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      expect(find.byType(BiodiversityDetailPage), findsOneWidget);
    });

    testWidgets('displays correct number of icons',
        (WidgetTester tester) async {
      const widget = BiodiversityCard(
        title: 'Test Title',
        description: 'Test Description',
        numberOfPlant: 10,
        icons: [
          ImageIcon(AssetImage('assets/icons/Acacia.png')),
          ImageIcon(AssetImage('assets/icons/Bamboo.png'))
        ],
        mostPlanted: [
          {'Plant A': 5}
        ],
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(find.byType(ImageIcon), findsNWidgets(2));
    });

    testWidgets('handles empty icon list gracefully',
        (WidgetTester tester) async {
      const widget = BiodiversityCard(
        title: 'Test Title',
        description: 'Test Description',
        numberOfPlant: 10,
        icons: [],
        mostPlanted: [
          {'Plant A': 5}
        ],
      );

      const testWidget = MaterialApp(home: Scaffold(body: widget));
      await tester.pumpWidget(testWidget);

      expect(find.byType(ImageIcon), findsNothing);
    });
  });
}
