import 'package:basketball_counter/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterStateIntial());

  int teamAPoint = 0;
  int teamBPoint = 0;

  void CounterIncrement({required String team, required int buttonNumber}) {
    if (team == 'A') {
      teamAPoint += buttonNumber;
      emit(TeamAIncrementCounterState());
    } else {
      teamBPoint += buttonNumber;
      emit(TeamBIncrementCounterState());
    }
  }

  ResetCounter() {
    teamAPoint = 0;
    teamBPoint = 0;
    emit(ResetCounterState());
  }
}
