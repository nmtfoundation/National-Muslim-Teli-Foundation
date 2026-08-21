import 'package:ai_teacher/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('login screen shows demo accounts and role chips', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: AiTeacherApp()));
    await tester.pump();

    expect(find.textContaining('एआई टीचर'), findsWidgets);
    expect(find.textContaining('student@demo.com'), findsWidgets);
    expect(find.text('लॉग इन'), findsOneWidget);
  });
}
