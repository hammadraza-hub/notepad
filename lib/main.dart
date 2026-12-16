import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'theme/app_colors.dart';
import 'features/authentication/providers/auth_provider.dart';
import 'features/authentication/data/auth_repository.dart';
import 'features/authentication/screens/auth_gate.dart';
import 'features/notes/providers/notes_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const emulatorHost = String.fromEnvironment('FIREBASE_EMULATOR_HOST');
  final firebaseApp = emulatorHost.isEmpty
      ? await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        )
      : await Firebase.initializeApp(demoProjectId: 'demo-notenest');
  final firebaseAuth = FirebaseAuth.instanceFor(app: firebaseApp);
  final firestore = FirebaseFirestore.instanceFor(app: firebaseApp);
  final functions = FirebaseFunctions.instanceFor(app: firebaseApp);
  if (emulatorHost.isNotEmpty) {
    await firebaseAuth.useAuthEmulator(emulatorHost, 9099);
    firestore.useFirestoreEmulator(emulatorHost, 8080);
    functions.useFunctionsEmulator(emulatorHost, 5001);
  }
  final authRepository = AuthRepository(
    auth: firebaseAuth,
    firestore: firestore,
    functions: functions,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              AuthProvider(authRepository: authRepository)..initialize(),
        ),

        ChangeNotifierProxyProvider<AuthProvider, NotesProvider>(
          create: (_) => NotesProvider(),

          update: (_, authProvider, notesProvider) {
            final provider = notesProvider ?? NotesProvider();

            provider.updateAuth(authProvider);

            return provider;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final auth = context.read<AuthProvider>();
    if (state == AppLifecycleState.resumed &&
        auth.user != null &&
        !auth.isBusy) {
      auth.refreshUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = context.select<AuthProvider, String?>((auth) => auth.uid);
    return MaterialApp(
      key: ValueKey(uid),
      debugShowCheckedModeBanner: false,
      title: 'NoteNest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.surface,
      ),
      home: const AuthGate(),
    );
  }
}
