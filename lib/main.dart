import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/bloc_provider/multi_bloc_provider.dart';
import 'core/bloc_provider/theme_provider.dart';
import 'core/global/app_global.dart';
import 'core/local/preferences/secure_prefs.dart';
import 'core/route/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeApp();
  runApp(const ProvideMultiBloc(child: MyApp()));
}

Future<void> initializeApp() async {
  await SecurePreferences.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppGlobal.setScreenSize(
      MediaQuery.sizeOf(context).width,
      MediaQuery.sizeOf(context).height,
    );
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Listener(
      onPointerDown: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: MaterialApp.router(
        theme: themeProvider.themeData,
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
