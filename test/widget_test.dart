import 'package:dumlan_mobprog/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app opens on the home feed', (WidgetTester tester) async {
    await tester.pumpWidget(const DumlanFacebook());
    await tester.pumpAndSettle();

    expect(find.text('Facenotes'), findsOneWidget);
    expect(find.text('Joel Embidd'), findsWidgets);
  });
}
