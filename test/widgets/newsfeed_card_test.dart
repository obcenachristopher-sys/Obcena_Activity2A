import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:obcena_mobprog/widgets/newsfeed_card.dart';

Widget _buildApp(int numOfLikes) {
  return ScreenUtilInit(
    designSize: const Size(412, 715),
    builder: (context, child) {
      return MaterialApp(
        home: Scaffold(
          body: NewsfeedCard(
            userName: 'Steve Rogers',
            postContent: 'I can do this all day!',
            numOfLikes: numOfLikes,
          ),
        ),
      );
    },
  );
}

void main() {
  testWidgets('keeps the liked state when the parent updates the like count', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 715);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_buildApp(10));
    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.text('11'), findsOneWidget);

    await tester.pumpWidget(_buildApp(20));
    await tester.pump();

    expect(find.text('21'), findsOneWidget);

    await tester.tap(find.text('Like'));
    await tester.pump();

    expect(find.text('20'), findsOneWidget);
  });
}
