


import 'package:bloc_saint_grial/new_bloc/new_bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NeoBloc extends Cubit<NeoCounterState> {
  NeoBloc() : super(const NeoCounterState());

  void increment() {
    emit(NeoCounterState(count: state.count + 1));
  }

}


