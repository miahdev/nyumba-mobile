import 'package:flutter_test/flutter_test.dart';

import 'package:nyumba_mobile/main.dart';

void main() {
  testWidgets('Onboarding shows Get Started CTA', (WidgetTester tester) async {
    await tester.pumpWidget(const NyumbaApp());

    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('NYumba'), findsOneWidget);
  });
}
