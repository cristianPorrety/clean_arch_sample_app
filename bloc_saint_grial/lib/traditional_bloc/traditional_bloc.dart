

import 'package:bloc_saint_grial/new_bloc/new_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class CounterEvent {}

class Increment extends CounterEvent {}


class CounterBloc extends Bloc<CounterEvent, NeoCounterState> {
  CounterBloc() : super(const NeoCounterState()) {
    on<Increment>((event, emit) => emit(NeoCounterState(count: state.count + 1)));
  }
}

