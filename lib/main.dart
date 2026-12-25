import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:my_app4/cubit/counter_cubit.dart';
import 'package:my_app4/home.dart';

// import 'package:my_app4/home.dart';
// import 'package:provider/provider.dart';
// import 'package:provider/single_child_widget.dart';

// import './Model/cart.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({Key? Key}) : super(key: Key);
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homepage()),
    );
  }
}
