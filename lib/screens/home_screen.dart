import 'package:flutter/material.dart';
import 'package:themes_in_flutter/app/cubit/app_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Themes In Flutter'), centerTitle: true),
      body: Center(
        child: Column(
          spacing: 30,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                AppCubit.get(context).selectTheme(ThemeModeState.light);
              },
              child: Text('Light Mode'),
            ),
            ElevatedButton(
              onPressed: () {
                AppCubit.get(context).selectTheme(ThemeModeState.dark);
              },
              child: Text('Dark Mode'),
            ),
            ElevatedButton(
              onPressed: () {
                AppCubit.get(context).selectTheme(ThemeModeState.system);
              },
              child: Text('System Default'),
            ),
          ],
        ),
      ),
    );
  }
}
