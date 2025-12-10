import 'package:flutter_test/flutter_test.dart';
import 'package:app/main.dart';
import 'package:app/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Initialize SharedPreferences for testing
    SharedPreferences.setMockInitialValues({});

    // Initialize storage service
    final storageService = await StorageService.init();

    // Build our app and trigger a frame
    await tester.pumpWidget(MyApp(storageService: storageService));

    // Verify that the app starts
    expect(find.byType(MyApp), findsOneWidget);
  });
}
