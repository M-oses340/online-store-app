import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart' as di;
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/shop/bloc/shop_bloc.dart';
import 'features/tabs/presentation/screens/tabs_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Fixes the "Doubled Bar" issue by making the OS bar transparent
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarColor: Colors.transparent,
  ));

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  await di.init();
  runApp(const MyApp());
}

// 1. Define AuthWrapper HERE (or move to a separate file) to ensure the compiler sees it
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Authenticated) {
          // Success: Use the session (synced with your login pin) to enter the app
          return const TabsScreen();
        } else if (state is AuthLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF1DB954)),
            ),
          );
        }
        return const LoginScreen();
      },
    );
  }
}

// 2. Now define MyApp
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di.sl<AuthBloc>()..add(AuthCheckRequested()),
        ),
        BlocProvider(
          create: (context) => di.sl<ShopBloc>()..add(LoadProducts()),
        ),
      ],
      child: MaterialApp(
        title: 'Sokoni App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: const Color(0xFF1DB954),
          scaffoldBackgroundColor: Colors.black,
          useMaterial3: true,
        ),
        // AuthWrapper is now recognized because it was defined above
        home: const AuthWrapper(),
      ),
    );
  }
}