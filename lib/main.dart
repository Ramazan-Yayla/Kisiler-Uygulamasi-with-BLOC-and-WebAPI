import 'package:flutter/material.dart';
import 'package:kisiler_uygulamasi/ui/cubit/kayitSayfa_cubit.dart';
import 'package:kisiler_uygulamasi/ui/cubit/kisiDetaySayfa_cubit.dart';
import 'package:kisiler_uygulamasi/ui/views/anasayfa.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisiler_uygulamasi/ui/cubit/anasayfa_cubit.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AnaSayfaCubit()),
        BlocProvider(create: (context) => KayitSayfaCubit()),
        BlocProvider(create: (context) => KisiDetaySayfCubit())
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: Anasayfa(),
      ),
    );
  }
}

