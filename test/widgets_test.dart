import 'package:bs23/core/config/network/api_exception.dart';
import 'package:bs23/core/global/util/global_function.dart';
import 'package:bs23/core/global/widgets/custom_bottom_sheet.dart';
import 'package:bs23/core/global/widgets/custom_gradient_progress_bar.dart';
import 'package:bs23/core/global/widgets/custom_pin_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> show(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(375, 850);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 850),
      builder: (_, _) => MaterialApp(
        home: Scaffold(body: Center(child: child)),
      ),
    ),
  );
}

Future<void> openSheet(WidgetTester tester, Widget content) async {
  await show(
    tester,
    Builder(
      builder: (context) => TextButton(
        onPressed: () => CustomBottomSheet.showSheet(context, content),
        child: const Text('open'),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('PIN view accepts typing', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    String? completed;
    await show(
      tester,
      CustomPinView(
        controller: controller,
        validator: (_) => null,
        onCompleted: (pin) => completed = pin,
      ),
    );
    await tester.enterText(find.byType(EditableText), '123456');
    await tester.pumpAndSettle();
    expect(completed, '123456');
  });

  testWidgets('bottom sheet PIN survives a rebuild', (tester) async {
    final controller = TextEditingController(text: 'old');
    addTearDown(controller.dispose);
    Widget view() => CustomPinViewBottomSheet(controller: controller);
    await show(tester, view());
    expect(controller.text, isEmpty);
    controller.text = '12';
    await show(tester, view());
    expect(controller.text, '12');
  });

  testWidgets('bottom sheet fits its content and scrolls when tall', (
    tester,
  ) async {
    await openSheet(tester, const Text('hello'));
    expect(tester.getSize(find.byType(BottomSheet)).height, lessThan(200));
    await tester.pumpWidget(const SizedBox());
    await openSheet(tester, const SizedBox(height: 2000));
    expect(tester.takeException(), isNull);
  });

  testWidgets('progress bar limits its value', (tester) async {
    await show(tester, const GradientProgressBar(value: -0.2));
    expect(tester.takeException(), isNull);
  });

  test('getDayLabel names only the last week', () {
    final now = DateTime.now();
    DateTime daysAgo(int days) => DateTime(now.year, now.month, now.day - days);
    expect(getDayLabel(now), 'Today');
    expect(getDayLabel(daysAgo(1)), 'Yesterday');
    expect(getDayLabel(daysAgo(3)), endsWith('day'));
    expect(getDayLabel(daysAgo(20)), formatDate(daysAgo(20)));
  });

  test('errorMessage hides technical details', () {
    expect(errorMessage(const ApiException('No connection')), 'No connection');
    expect(errorMessage(TypeError()), startsWith('Something went wrong'));
  });
}
