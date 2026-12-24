import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app4/cubit/counter_State.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(0));

  increment() {
    emit(CounterState(state.counter + 1));
  }

  decrement() {
    emit(CounterState(state.counter - 1));
  }
}
