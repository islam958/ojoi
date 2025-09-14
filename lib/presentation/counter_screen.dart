import 'dart:async';

import 'package:counter/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  Timer? _timer;

  void _startIncrement() {
    _timer = Timer.periodic(Duration(milliseconds: 10), (_) {
      context.read<CounterCubit>().increment();
    });
  }

  void _endIncrement() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _endIncrement();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            context.read<CounterCubit>().increment();
          },
          onLongPress: () {
            _startIncrement();
          },
          onLongPressEnd: (_) {
            _endIncrement();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<CounterCubit, int>(
                builder: (context, state) {
                  return Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: Center(
                      child: Text(
                        state.toString(),
                        style: TextStyle(color: Colors.white, fontSize: 24),
                      ),
                    ),
                  );
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: CircleBorder(),
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  context.read<CounterCubit>().clear();
                },
                child: Text("clear", style: TextStyle(color: Colors.yellow)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
