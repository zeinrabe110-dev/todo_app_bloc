import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app4/cubit/counter_State.dart';
import 'package:my_app4/cubit/counter_cubit.dart';
// import 'package:my_app4/home.dart';
// import 'package:provider/provider.dart';
// import 'package:provider/single_child_widget.dart';

// import './Model/cart.dart';

void main() {
  runApp(MyApp());
  //ChangeNotifierProvider(create: (context) => Model(), child: const MyApp()),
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
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            title: Text("Cours Bloc"),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ButtonAdd(),
                  BlocBuilder<CounterCubit, CounterState>(
                    builder: (context, state) {
                      return Textcounter(Counter: state.counter);
                    },
                  ),
                  Buttonremove(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
//  mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 IconButton(onPressed: () {}, icon: Icon(Icons.add, size: 40)),

//                 Text("${Counter}", style: TextStyle(fontSize: 50)),
//                 IconButton(
//                   onPressed: () {},
//                   icon: Icon(Icons.remove, size: 40),
//                 ),
//               ],
//             ),
//           ],
