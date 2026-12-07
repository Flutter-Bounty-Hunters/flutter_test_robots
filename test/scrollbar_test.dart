import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_test_robots/flutter_test_robots.dart';

void main() {
  group("Scrollbar interactions >", () {
    testWidgets("drags a RawScrollbar down and up without an explicit finder", (tester) async {
      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);

      await tester.pumpWidget(
        WidgetsApp(
          color: const Color(0xFFFFFFFF),
          builder: (context, child) => SizedBox(
            width: 300,
            height: 300,
            child: RawScrollbar(
              controller: scrollController,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: scrollController,
                child: const SizedBox(width: 300, height: 1000),
              ),
            ),
          ),
        ),
      );

      expect(scrollController.offset, 0);

      await tester.dragScrollbarDown(150);
      expect(scrollController.offset, greaterThan(0));

      final offsetAfterDragDown = scrollController.offset;
      await tester.dragScrollbarUp(150);
      expect(scrollController.offset, lessThan(offsetAfterDragDown));
    });
  });
}
