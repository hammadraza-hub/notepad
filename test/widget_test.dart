import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:notepad/features/authentication/providers/auth_provider.dart';

import 'support/fake_auth_repository.dart';

import 'package:material_ui/material_ui.dart';

import 'package:notepad/main.dart';
import 'package:notepad/screens/login_screen.dart';
import 'package:notepad/screens/multi_select_screen.dart';
import 'package:notepad/screens/notepad_screen.dart';
import 'package:notepad/screens/notes_home_screen.dart';
import 'package:notepad/screens/onboarding_screen.dart';
import 'package:notepad/screens/onboarding_step2_screen.dart';
import 'package:notepad/screens/onboarding_step3_screen.dart';
import 'package:notepad/screens/reset_password_screen.dart';
import 'package:notepad/screens/signup_screen.dart';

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
  Widget withAuth(Widget child) =>
      ChangeNotifierProvider<AuthProvider>.value(value: auth, child: child);

  testWidgets('Splash screen shows the NoteNest brand', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MyApp()));

    expect(find.text('NoteNest'), findsOneWidget);
    expect(find.text('Ready'), findsOneWidget);
    expect(find.text('v1.0 • Secure Cloud Sync'), findsOneWidget);
  });

  testWidgets('Onboarding step one shows the capture message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: OnboardingScreen())),
    );

    expect(find.text('Onboarding Step 1'), findsOneWidget);
    expect(find.text('Step 1 of 3'), findsOneWidget);
    expect(find.text('Capture ideas instantly'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('Onboarding step two shows the organization message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: OnboardingStep2Screen())),
    );

    expect(find.text('Onboarding Step 2'), findsOneWidget);
    expect(find.text('Stay organized'), findsOneWidget);
    expect(find.text('Daily Routines'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('Onboarding step three shows the security message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: OnboardingStep3Screen())),
    );

    expect(find.text('Onboarding Step 3'), findsOneWidget);
    expect(find.text('256-BIT ENCRYPTED'), findsOneWidget);
    expect(find.text('Safe and synced'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('Step three Sign In opens the login screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: OnboardingStep3Screen())),
    );

    await tester.scrollUntilVisible(find.text('Sign In'), 100);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('Login screen shows the login form and toggles password', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: LoginScreen())));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Log in to sync your notes & ideas'), findsOneWidget);
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Google sign-in coming soon'), findsOneWidget);
    expect(find.text('Continue as guest'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('Login screen Sign Up opens the signup screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: LoginScreen())));

    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -800),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('Signup screen shows the create account form', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: SignupScreen())));

    expect(find.text('Join NoteNest'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Safe & Private'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Personalized greeting'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Confirm password'), findsOneWidget);
    expect(find.text('At least 6 characters required'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Google sign-in coming soon'), findsOneWidget);
    expect(find.text('Your nest is ready'), findsOneWidget);
    expect(find.text('Already have an account?'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));

    await tester.tap(find.byIcon(Icons.visibility_outlined).last);
    await tester.pump();

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('Login Forgot password opens the reset screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: LoginScreen())));

    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -500),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    expect(find.text('Reset password'), findsOneWidget);
  });

  testWidgets('Reset password screen sends a link and shows success', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: ResetPasswordScreen())),
    );

    expect(find.text('Encrypted & Safe'), findsOneWidget);
    expect(find.text('Quick Nest Recovery'), findsOneWidget);
    expect(find.text('Reset password'), findsOneWidget);
    expect(find.text('Spam folder check'), findsOneWidget);
    expect(find.text('Back to Log In'), findsOneWidget);
    expect(find.text('Send Reset Link'), findsOneWidget);
    expect(find.byIcon(Icons.cancel_outlined), findsNothing);

    await tester.enterText(find.byType(TextField), 'alex.morgan@example.com');
    await tester.pump();

    expect(find.byIcon(Icons.cancel_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.cancel_outlined));
    await tester.pump();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      isEmpty,
    );

    await tester.enterText(find.byType(TextField), 'alex.morgan@example.com');
    await tester.pump();
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -400),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send Reset Link'));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.text('Link on its way!'), findsOneWidget);
  });

  testWidgets('Notes dashboard shows greeting, sections and note cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    expect(find.text('NoteNest'), findsOneWidget);
    expect(find.text('My Notes'), findsOneWidget);
    expect(find.text('6 notes · 2 pinned'), findsOneWidget);
    expect(find.text('Pinned'), findsNWidgets(2));
    expect(find.text('Others'), findsOneWidget);
    expect(find.text('Grid'), findsOneWidget);
    expect(find.byKey(const Key('filter_all')), findsOneWidget);
    expect(find.text('Weekend Farmers Market'), findsOneWidget);
    expect(find.text('Morning Rituals'), findsOneWidget);
    expect(find.text('Book Club Picks'), findsOneWidget);
    expect(find.text('Private Journal'), findsOneWidget);
    expect(find.text('Design Inspiration'), findsOneWidget);
    expect(find.text('Iced Matcha Latte'), findsOneWidget);
  });

  testWidgets('Notes dashboard toggles between grid and list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    expect(find.text('Grid'), findsOneWidget);
    expect(find.byIcon(Icons.grid_view), findsOneWidget);

    await tester.tap(find.byKey(const Key('view_toggle')));
    await tester.pump();

    expect(find.text('List'), findsOneWidget);
    expect(find.byIcon(Icons.view_agenda), findsOneWidget);
  });

  testWidgets('Notes dashboard filters notes by category', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    await tester.tap(find.byKey(const Key('filter_pinned')));
    await tester.pump();

    expect(find.text('Weekend Farmers Market'), findsOneWidget);
    expect(find.text('Morning Rituals'), findsOneWidget);
    expect(find.text('Book Club Picks'), findsNothing);

    await tester.tap(find.byKey(const Key('filter_checklists')));
    await tester.pump();

    expect(find.text('Morning Rituals'), findsOneWidget);
    expect(find.text('Weekend Farmers Market'), findsNothing);
  });

  testWidgets('Notes dashboard toggles checklist items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    final item = find.text('Write 3 gratitudes');
    expect(tester.widget<Text>(item).style?.decoration, TextDecoration.none);

    await tester.tap(find.byKey(const Key('checklist_Write 3 gratitudes')));
    await tester.pump();

    expect(
      tester.widget<Text>(item).style?.decoration,
      TextDecoration.lineThrough,
    );
  });

  testWidgets('Notes dashboard nav items open Calendar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    await tester.tap(find.byKey(const Key('nav_Reminders')));
    await tester.pumpAndSettle();

    expect(find.text('March 2025'), findsOneWidget);
  });

  testWidgets('Notes home screen shows the open navigation drawer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: NotesHomeScreen())),
    );

    expect(find.text('Notes Home'), findsOneWidget);
    expect(find.byKey(const Key('drawer_scrim')), findsOneWidget);
    expect(find.text('Guest'), findsOneWidget);
    expect(find.text('Guest account'), findsOneWidget);
    expect(find.text('NoteNest Pro'), findsOneWidget);
    expect(find.text('Upgrade Now'), findsOneWidget);
    expect(find.text('v2.4.0 (52)'), findsOneWidget);
    expect(find.byKey(const Key('drawer_item_All Notes')), findsOneWidget);
  });

  testWidgets('Notes home drawer closes on scrim and reopens from menu', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: NotesHomeScreen())),
    );

    await tester.tap(find.byKey(const Key('drawer_scrim')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('drawer_scrim')), findsNothing);

    await tester.tap(find.byKey(const Key('home_menu_button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('drawer_scrim')), findsOneWidget);
  });

  testWidgets('Notes home drawer nav item opens Calendar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: NotesHomeScreen())),
    );

    await tester.tap(find.byKey(const Key('drawer_item_Calendar')));
    await tester.pumpAndSettle();

    expect(find.text('March 2025'), findsOneWidget);
    expect(find.byKey(const Key('drawer_scrim')), findsNothing);
  });

  testWidgets('Dashboard menu opens notes home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    await tester.tap(find.byKey(const Key('dashboard_menu_button')));
    await tester.pumpAndSettle();

    expect(find.text('Notes Home'), findsOneWidget);
  });

  testWidgets('Multi select mode shows contextual bar, cards and dock', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: MultiSelectScreen())),
    );

    expect(find.text('Multi Select Mode'), findsOneWidget);
    expect(find.text('3 selected'), findsOneWidget);
    expect(find.text('3 items chosen'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('18'), findsOneWidget);
    expect(find.text('Weekend Farmers Market'), findsOneWidget);
    expect(find.text('Morning Rituals'), findsOneWidget);
    expect(find.text('Book Club Picks'), findsOneWidget);
    expect(find.text('Design Inspiration'), findsOneWidget);
    expect(find.text('Private Journal'), findsOneWidget);
    expect(find.text('Iced Matcha Latte'), findsOneWidget);
    expect(find.text('Move to'), findsOneWidget);
  });

  testWidgets('Multi select mode toggles card selection and counts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: MultiSelectScreen())),
    );

    await tester.tap(find.byKey(const Key('note_card_Morning Rituals')));
    await tester.pump();

    expect(find.text('2 selected'), findsOneWidget);
    expect(find.text('2 items chosen'), findsOneWidget);

    await tester.drag(
      find.byKey(const Key('multi_select_scroll')),
      const Offset(0, -400),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('note_card_Book Club Picks')));
    await tester.pump();

    expect(find.text('3 selected'), findsOneWidget);
    expect(find.text('3 items chosen'), findsOneWidget);
  });

  testWidgets('Multi select mode cancel clears all selection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: MultiSelectScreen())),
    );

    await tester.tap(find.byKey(const Key('cab_close')));
    await tester.pump();

    expect(find.text('0 selected'), findsOneWidget);
    expect(find.text('0 items chosen'), findsOneWidget);
  });

  testWidgets('Multi select mode contextual action shows message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      withAuth(const MaterialApp(home: MultiSelectScreen())),
    );

    await tester.tap(find.byKey(const Key('cab_archive')));
    await tester.pump();

    expect(find.text('Archive notes will be added soon'), findsOneWidget);
  });

  testWidgets('Dashboard opens multi select mode', (WidgetTester tester) async {
    await tester.pumpWidget(withAuth(const MaterialApp(home: NotepadScreen())));

    await tester.tap(find.byKey(const Key('dashboard_multi_select_button')));
    await tester.pumpAndSettle();

    expect(find.text('Multi Select Mode'), findsOneWidget);
  });
}
