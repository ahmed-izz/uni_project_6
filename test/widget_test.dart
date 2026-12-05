import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:week6_api_app/features/categories/presentation/widgets/category_form_dialog.dart';

void main() {
  testWidgets('CategoryFormDialog renders add mode correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: CategoryFormDialog(
            onSubmit: (_) async => true,
          ),
        ),
      ),
    );

    expect(find.text('إضافة قسم جديد'), findsOneWidget);
    expect(find.text('إضافة'), findsOneWidget);
  });
}