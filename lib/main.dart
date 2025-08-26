import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:themes_in_flutter/app/cubit/app_cubit.dart';
import 'package:themes_in_flutter/cache/cahce_helper.dart';
import 'package:themes_in_flutter/screens/home_screen.dart';
import 'package:themes_in_flutter/theme/dark_theme.dart';
import 'package:themes_in_flutter/theme/light_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(),
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const HomeScreen(),
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: AppCubit.get(context).getTheme(),
          );
        },
      ),
    );
  }
}
