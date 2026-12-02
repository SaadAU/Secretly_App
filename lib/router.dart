import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secretly_app/app_providers.dart';
import 'package:secretly_app/features/auth/auth_controller.dart';
import 'package:secretly_app/features/auth/setup_screen.dart';
import 'package:secretly_app/features/auth/unlock_screen.dart';
import 'package:secretly_app/features/credentials/edit_credential_screen.dart';
import 'package:secretly_app/features/home/home_shell.dart';
import 'package:secretly_app/features/notes/edit_note_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/unlock',
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (auth.status == VaultStatus.loading) {
        return '/unlock';
      }
      if (auth.status == VaultStatus.setupRequired && location != '/setup') {
        return '/setup';
      }
      if (auth.status == VaultStatus.locked &&
          location != '/unlock' &&
          location != '/setup') {
        return '/unlock';
      }
      if (auth.status == VaultStatus.unlocked &&
          (location == '/unlock' || location == '/setup')) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/setup', builder: (context, state) => const SetupScreen()),
      GoRoute(
        path: '/unlock',
        builder: (context, state) => const UnlockScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeShell()),
      GoRoute(
        path: '/credential/edit',
        builder: (context, state) =>
            EditCredentialScreen(existing: state.extra as dynamic),
      ),
      GoRoute(
        path: '/note/edit',
        builder: (context, state) =>
            EditNoteScreen(existing: state.extra as dynamic),
      ),
    ],
  );
});
