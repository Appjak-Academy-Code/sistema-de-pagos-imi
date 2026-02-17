import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'domain/entities/user_entity.dart';
import 'firebase_options.dart';
import 'routes/app_routes.dart';
import 'presentation/controllers/auth_controller.dart';
import 'presentation/providers/auth_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  late BeamerDelegate routerDelegate;

  @override
  void initState() {
    super.initState();
    _createRouterDelegate();
  }

  void _createRouterDelegate() {
    routerDelegate = BeamerDelegate(
      initialPath: '/',
      locationBuilder: BeamerLocationBuilder(
        beamLocations: [
          HomeLocation(),
          AuthLocation(),
          DashboardLocation(),
        ],
      ),
      guards: [
        BeamGuard(
          pathPatterns: ['/dashboard'],
          check: (context, location) {
            final authState = ref.read(authControllerProvider);
            if (authState.status == AuthStatus.initial) {
              return false;
            }
            return authState.status == AuthStatus.authenticated;
          },
          beamToNamed: (origin, target) => '/login',
        ),
      ],
      notFoundPage: const BeamPage(
        key: ValueKey('not-found'),
        child: Scaffold(
          body: Center(child: Text('Página no encontrada')),
        ),
      ),
      transitionDelegate: const NoAnimationTransitionDelegate(),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Listen to auth state changes and redirect
    ref.listen<AuthState>(authControllerProvider, (_, state) {
      if (state.status == AuthStatus.authenticated) {
        // If we are not already on the dashboard, go there
        if (routerDelegate.currentConfiguration?.uri.path != '/dashboard') {
          routerDelegate.beamToNamed('/dashboard');
        }
      } else if (state.status == AuthStatus.unauthenticated) {
        // If we are not already on login, go there
        if (routerDelegate.currentConfiguration?.uri.path != '/login') {
          routerDelegate.beamToNamed('/login');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Instituto Mexicano Tepeaca',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB62F30)),
        useMaterial3: true,
      ),
      routerDelegate: routerDelegate,
      routeInformationParser:  BeamerParser(),
      backButtonDispatcher: BeamerBackButtonDispatcher(delegate: routerDelegate),
    );
  }
}