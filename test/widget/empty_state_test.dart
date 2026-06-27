import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resume_ai/core/widgets/empty_state_widget.dart';

void main() {
  testWidgets('EmptyStateWidget displays title and subtitle', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            icon: Icons.inbox,
            title: 'No items',
            subtitle: 'Create your first item',
          ),
        ),
      ),
    );

    expect(find.text('No items'), findsOneWidget);
    expect(find.text('Create your first item'), findsOneWidget);
    expect(find.byIcon(Icons.inbox), findsOneWidget);
  });
}
