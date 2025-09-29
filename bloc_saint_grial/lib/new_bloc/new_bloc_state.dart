

import 'package:equatable/equatable.dart';

class NeoCounterState extends Equatable {

  final int count;

  const NeoCounterState({this.count = 0});

  @override
  // TODO: implement props
  List<Object?> get props => [count];


}

