import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'routes/app_routes.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const EuropeanPayApp());
}

class EuropeanPayApp extends StatelessWidget {
  const EuropeanPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider makes AuthProvider available to every
    // screen in the app via context.watch<AuthProvider>() / context.read<AuthProvider>().
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'EuropeanPay',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.backgroundLight,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryNavy,
            primary: AppColors.primaryNavy,
            error: AppColors.error,
          ),
          fontFamily: 'Roboto',
        ),
        // The app always starts at the splash screen...
        initialRoute: AppRoutes.splash,
        // ...and every subsequent Navigator.pushNamed() call is resolved here.
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}
