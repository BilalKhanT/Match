import 'package:Match/core/bloc_provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/home/logic/home_cubit.dart';

class ProvideMultiBloc extends StatelessWidget {
  final Widget child;

  const ProvideMultiBloc({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
      MultiBlocProvider(providers: [
        BlocProvider(
          create: (context) => HomeCubit(),
        ),
      ]
          , child: child),
    ]);
  }
}