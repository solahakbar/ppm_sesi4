import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:nusa_bookstore/main.dart';
import 'package:nusa_bookstore/providers/cart_provider.dart';
import 'package:nusa_bookstore/providers/theme_provider.dart';

void main() {
  testWidgets('NusaBookstore tampil dengan benar', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const NusaBookstoreApp(),
      ),
    );

    expect(find.text('NusaBookstore'), findsOneWidget);
  });
}
