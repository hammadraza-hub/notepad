import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../../../screens/login_screen.dart';
import '../../../screens/notepad_screen.dart';
import '../../../screens/splash_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!auth.isInitialized && auth.errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(auth.errorMessage!, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: auth.initialize,
                  child: const Text('Try Again'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    if (auth.user == null) return const LoginScreen();
    if (auth.isRegistered) return const NotepadScreen();
    return const SplashScreen();
  }
}
