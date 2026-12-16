import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/presentation/widgets/podcast/expandable_description.dart';

void main() {
  Widget host(String text) => MaterialApp(
    home: Scaffold(
      body: SizedBox(
        width: 300,
        child: ExpandableDescription(text: text, collapsedLines: 2),
      ),
    ),
  );

  testWidgets('a short text has no toggle', (tester) async {
    await tester.pumpWidget(host('Short'));
    expect(find.text('Read more'), findsNothing);
  });

  testWidgets('a long text can be read in full and folded again', (
    tester,
  ) async {
    final text = List.filled(60, 'word').join(' ');
    await tester.pumpWidget(host(text));
    expect(tester.widget<Text>(find.text(text)).maxLines, 2);
    await tester.tap(find.text('Read more'));
    await tester.pump();
    expect(tester.widget<Text>(find.text(text)).maxLines, isNull);
    await tester.tap(find.text('Show less'));
    await tester.pump();
    expect(tester.widget<Text>(find.text(text)).maxLines, 2);
  });
}
