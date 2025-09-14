import 'package:counter_application/screens/home/cubit/counter_app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterAppCubit(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.grey,
          centerTitle: true,
          title: Text(
            "Counter App",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: BlocBuilder<CounterAppCubit, CounterAppState>(
            builder: (context, state) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      color: Colors.orange,
                      child: IconButton(
                          onPressed: () {
                            context.read<CounterAppCubit>().increment();
                          },
                          icon: Icon(
                            Icons.add,
                            size: 50,
                          ))),
                  SizedBox(width: 100),
                  BlocBuilder<CounterAppCubit, CounterAppState>(
                    builder: (context, state) {
                      return Text(
                        state.count.toString(),
                        style: TextStyle(
                          fontSize: 60,
                        ),
                      );
                    },
                  ),
                  SizedBox(width: 100),
                  Container(
                      color: Colors.orange,
                      child: IconButton(
                          onPressed: () {
                            context.read<CounterAppCubit>().decrement();
                          },
                          icon: Icon(
                            Icons.remove,
                            size: 50,
                          ))),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
