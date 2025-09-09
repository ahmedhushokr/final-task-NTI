import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tag_app/cubit/glamora_cubit.dart';
import 'package:tag_app/presentation/pages/home_screen.dart';
// import 'package:tag_app/presentation/cart/model/data.dart';

void main() {
  // CartData cartData =CartData();
  // cartData.addCart();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GlamoraCubit()..getDatCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MyHomePage(),
      ),
    );
  }
}
