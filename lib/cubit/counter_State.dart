class CounterState {
  int counter = 0;
  CounterState(this.counter);
}

class IncrementCounter extends CounterState {
  IncrementCounter(super.counter);
}

class decrementCounter extends CounterState {
  decrementCounter(super.counter);
}
