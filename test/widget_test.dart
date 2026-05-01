import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_pet_care/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PetCareApp());

    // Verify that our app name is shown.
    expect(find.text('泡泡爪爪 - 宠物护理'), findsOneWidget);
  });
}
