import 'package:app_photo_boot_tet_2026/viewmodels/login/login_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/viewmodels/project/project_viewmodel.dart';
import 'package:app_photo_boot_tet_2026/views/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'di.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LoginViewModel>(
          create: (_) => buildLoginVN(),
        ),
        ChangeNotifierProvider<ProjectViewmodel>(
          create: (_) => buildProjectVM(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const LoginPage(),
      ),
    );
  }
}