import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/dependencies.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/projects/presentation/providers/project_provider.dart';
import 'app.dart';

/// Punto de entrada de la aplicación BankIdea
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DI.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DI.authProvider),
        ChangeNotifierProvider(create: (_) => DI.projectProvider),
      ],
      child: const MyApp(),
    ),
  );
}
