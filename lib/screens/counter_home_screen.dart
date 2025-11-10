import 'package:basketball_counter/cubit/counter_cubit.dart';
import 'package:basketball_counter/cubit/counter_state.dart';
import 'package:basketball_counter/widgets/body_counter_screen.dart';
import 'package:basketball_counter/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterHomeScreen extends StatelessWidget {
  CounterHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterCubit, CounterState>(
      listener: (context, state) {
        if (state is TeamAIncrementCounterState) {
          //  teamApoint = BlocProvider.of<CounterCubit>(context).teamAPoint;
        } else {
          //   teamBpoint = BlocProvider.of<CounterCubit>(context).teamBPoint;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: kPrimaryColor,
            title: Text('CounterApp'),
          ),
          body: BodyCounterHome(),
        );
      },
    );
  }
}
