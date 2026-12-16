import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:notepad/main.dart';
import 'package:notepad/features/authentication/providers/auth_provider.dart';
import 'package:notepad/screens/login_screen.dart';
import 'package:notepad/screens/edit_profile_screen.dart';
import 'package:notepad/screens/notepad_screen.dart';
import 'package:notepad/screens/reset_password_screen.dart';

import 'support/fake_auth_repository.dart';

void main() {
  late AuthProvider auth;
  late FakeAuthRepository repository;
  setUp(() async {
    repository = FakeAuthRepository();
    auth = AuthProvider(authRepository: repository);
    await auth.initialize();
  });
  tearDown(() async {
    auth.dispose();
    await repository.changes.close();
  });
  Widget wrap(Widget child) =>
      ChangeNotifierProvider<AuthProvider>.value(value: auth, child: child);

  testWidgets(
    'login submits the form through the provider before opening notes',
    (tester) async {
      await tester.pumpWidget(wrap(const MaterialApp(home: LoginScreen())));
      await tester.enterText(find.byType(TextField).at(0), 'alex@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'password');
      await tester.ensureVisible(find.text('Log In'));
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();
      expect(repository.loginAttempts, 1);
      expect(auth.isRegistered, true);
      expect(find.byType(NotepadScreen), findsOneWidget);
    },
  );

  testWidgets('failed login stays on the form and displays the backend error', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const MaterialApp(home: LoginScreen())));
    await tester.enterText(find.byType(TextField).at(0), 'alex@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'incorrect');
    await tester.ensureVisible(find.text('Log In'));
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('Check your email and password.'), findsOneWidget);
    expect(find.byType(NotepadScreen), findsNothing);
  });

  testWidgets('reset request failure never displays a success banner', (
    tester,
  ) async {
    repository.failReset = true;
    await tester.pumpWidget(
      wrap(const MaterialApp(home: ResetPasswordScreen())),
    );
    await tester.enterText(find.byType(TextField), 'alex@example.com');
    await tester.ensureVisible(find.text('Send Reset Link'));
    await tester.tap(find.text('Send Reset Link'));
    await tester.pumpAndSettle();
    expect(find.text('Link on its way!'), findsNothing);
    expect(
      find.text('Check your internet connection and try again.'),
      findsOneWidget,
    );
  });

  testWidgets('profile form saves the entered name and bio', (tester) async {
    await tester.pumpWidget(wrap(const MaterialApp(home: EditProfileScreen())));
    await tester.enterText(find.byType(TextField).at(0), 'Ali');
    await tester.enterText(find.byType(TextField).at(2), 'My ideas');
    await tester.ensureVisible(find.text('Save Changes'));
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();
    expect(auth.profile?.displayName, 'Ali');
    expect(auth.profile?.bio, 'My ideas');
  });

  testWidgets('logout removes private routes and opens the login screen', (
    tester,
  ) async {
    await auth.signIn(email: 'alex@example.com', password: 'password');
    await tester.pumpWidget(wrap(const MyApp()));
    final navigator = Navigator.of(tester.element(find.byType(NotepadScreen)));
    navigator.push(
      MaterialPageRoute<void>(builder: (_) => const EditProfileScreen()),
    );
    await tester.pumpAndSettle();
    await auth.signOut();
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(EditProfileScreen), findsNothing);
    expect(find.byType(NotepadScreen), findsNothing);
  });
}
