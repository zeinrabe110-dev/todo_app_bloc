import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:my_app4/cubit/counter_cubit.dart';

class ButtonAdd extends StatelessWidget {
  const ButtonAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<CounterCubit>().increment();
      },
      icon: Icon(Icons.add, size: 40),
    );
  }
}

class Buttonremove extends StatelessWidget {
  const Buttonremove({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<CounterCubit>().decrement();
      },
      icon: Icon(Icons.remove, size: 40),
    );
  }
}

class Textcounter extends StatelessWidget {
  final int Counter;
  const Textcounter({super.key, required this.Counter});

  @override
  Widget build(BuildContext context) {
    return Text("${Counter}", style: TextStyle(fontSize: 50));
  }
}
