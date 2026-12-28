import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart';

void main() {
  testWidgets('CalendarView does not duplicate days during DST transition', (
    tester,
  ) async {
    // October 2026 contains a DST fall-back transition in many timezones (Oct 25, 2026).
    // Test that day 25 is rendered only once in the visible month.
    final testDate = DateTime(2026, 10, 15);

    await tester.pumpWidget(
      wrapApp(
        child: SizedBox(
          width: 400,
          height: 400,
          child: CalendarView(
            selectionMode: CalendarViewSelectionMode.single,
            initialStart: testDate,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Day 25 should appear exactly once in the calendar
    expect(find.text('25'), findsOneWidget);
    // Day 26 should also appear exactly once
    expect(find.text('26'), findsOneWidget);
  });

  Widget sized(CalendarView view) {
    return wrapApp(child: SizedBox(width: 400, height: 520, child: view));
  }

  ScrollPosition position(WidgetTester tester) {
    final scrollable = find.descendant(
      of: find.byType(CustomScrollView),
      matching: find.byType(Scrollable),
    );
    return tester.state<ScrollableState>(scrollable.first).position;
  }

  testWidgets('CalendarView shows every day of the last month', (tester) async {
    await tester.pumpWidget(
      sized(
        CalendarView(
          initialStart: DateTime(2030, 12, 10),
          displayDateEnd: DateTime(2030, 12, 31),
        ),
      ),
    );
    await tester.pumpAndSettle();

    for (var day = 1; day <= 31; day++) {
      expect(find.text('$day'), findsOneWidget, reason: 'December $day');
    }
  });

  testWidgets('CalendarView scrolls to both ends of its range', (tester) async {
    await tester.pumpWidget(
      sized(
        CalendarView(
          initialStart: DateTime(2020, 1, 10),
          displayDateStart: DateTime(2010),
          displayDateEnd: DateTime(2030, 12, 31),
        ),
      ),
    );
    await tester.pumpAndSettle();

    position(tester).jumpTo(position(tester).maxScrollExtent);
    await tester.pumpAndSettle();
    expect(find.text('December 2030'), findsOneWidget);

    position(tester).jumpTo(position(tester).minScrollExtent);
    await tester.pumpAndSettle();
    expect(find.text('January 2010'), findsOneWidget);
  });

  testWidgets('CalendarView opens the right month of a past year', (
    tester,
  ) async {
    await tester.pumpWidget(
      sized(
        CalendarView(
          initialStart: DateTime(2026, 6, 10),
          initialDisplayMode: CalendarViewDisplayMode.year,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Every row has four months. September to December 2023 is seven rows
    // before January 2026.
    final rowHeight =
        tester.getTopLeft(find.text('Jun').first).dy -
        tester.getTopLeft(find.text('Feb').first).dy;
    position(tester).jumpTo(-7 * rowHeight);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(Button, 'Dec').hitTestable());
    await tester.pumpAndSettle();

    expect(find.text('December 2023'), findsOneWidget);
  });
}
