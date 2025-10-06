import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:frontend/page/onboarding_screen.dart';
import 'package:frontend/page/setting.dart';
import 'package:frontend/page/home.dart';
import 'package:frontend/themes/themeprovider.dart';
import 'package:frontend/services/api_service.dart';
import 'package:frontend/blocs/app/app_bloc.dart';
import 'package:frontend/blocs/auth/auth_bloc.dart';
import 'package:frontend/blocs/backend/backend_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final apiService = ApiService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Themeprovider()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AppBloc>(
            create: (context) =>
                AppBloc(apiService: apiService)..add(AppInitialized()),
          ),
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(apiService: apiService),
          ),
          BlocProvider<BackendBloc>(
            create: (context) => BackendBloc(apiService: apiService),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartCare Bed',
      theme: context.watch<Themeprovider>().themeData,
      home: BlocBuilder<AppBloc, AppState>(
        builder: (context, state) {
          if (state is AppLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else if (state is AppAuthenticated) {
            return const Home();
          } else {
            return OnboardingScreen(
              onOpenSettings: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingPage()),
                );
              },
            );
          }
        },
      ),
    );
  }
}
