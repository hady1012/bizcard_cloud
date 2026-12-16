import 'package:bizcard_cloud/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Creating a card requires a name', (tester) async {
    await tester.pumpWidget(const BizCardApp());

    final createButton = find.text('צור כרטיס');
    await tester.ensureVisible(createButton);
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    expect(find.text('חובה למלא שם'), findsOneWidget);
  });
}
