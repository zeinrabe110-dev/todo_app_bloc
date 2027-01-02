import 'package:flutter/material.dart';
//import 'package:flutter_bloc/flutter_bloc.dart';

//import 'package:my_app4/cubit/counter_cubit.dart';

class ButtonCounter extends StatelessWidget {
  final void Function()? onPressed;
  final IconData icon;
  const ButtonCounter({super.key, required this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: Icon(icon));
  }
}

class Textcounter extends StatelessWidget {
  final int Counter;
  final Color color;
  const Textcounter({
    super.key,
    required this.Counter,
    this.color = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Text("${Counter}", style: TextStyle(fontSize: 50, color: color));
  }
}
