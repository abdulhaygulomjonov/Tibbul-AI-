import 'package:flutter_test/flutter_test.dart';
import 'package:medical_ai_mobile/main.dart';

void main() {
  testWidgets('shows Medical AI foundation home', (tester) async {
    await tester.pumpWidget(const MedicalAiApp());
    expect(find.text('Medical AI'), findsOneWidget);
    expect(find.text('Development foundation'), findsOneWidget);
  });
}
