import 'package:basketball_counter/cubit/counter_cubit.dart';
import 'package:basketball_counter/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BodyCounterHome extends StatelessWidget {
  const BodyCounterHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    'Team A',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '${BlocProvider.of<CounterCubit>(context).teamAPoint}',
                    style: TextStyle(fontSize: 70, fontWeight: FontWeight.w700),
                  ),
                  CustomButton(
                    text: 'Add 1 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'A', buttonNumber: 1);
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    text: 'Add 2 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'A', buttonNumber: 2);
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    text: 'Add 3 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'A', buttonNumber: 3);
                    },
                  ),
                ],
              ),
              Container(
                height: 350,
                width: 1,
                decoration: BoxDecoration(color: CupertinoColors.inactiveGray),
              ),
              Column(
                children: [
                  Text(
                    'Team B',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '${BlocProvider.of<CounterCubit>(context).teamBPoint}',
                    style: TextStyle(fontSize: 70, fontWeight: FontWeight.w700),
                  ),
                  CustomButton(
                    text: 'Add 1 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'B', buttonNumber: 1);
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    text: 'Add 2 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'B', buttonNumber: 2);
                    },
                  ),
                  SizedBox(height: 10),
                  CustomButton(
                    text: 'Add 3 Point',
                    onTap: () {
                      BlocProvider.of<CounterCubit>(
                        context,
                      ).CounterIncrement(team: 'B', buttonNumber: 3);
                    },
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 30),
          CustomButton(
            text: 'Reset',
            onTap: () {
              BlocProvider.of<CounterCubit>(context).ResetCounter();
            },
          ),
        ],
      ),
    );
  }
}
