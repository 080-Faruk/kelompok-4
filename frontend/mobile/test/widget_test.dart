
import 'package:flutter_test/flutter_test.dart';
import 'package:mikrokredensial_mobile/main.dart';

void main() {
  testWidgets('Aplikasi Mikrokredensial menampilkan halaman login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MikroKredensialApp());

    expect(find.text('Selamat Datang!'), findsOneWidget);
    expect(find.text('Email Mahasiswa'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
