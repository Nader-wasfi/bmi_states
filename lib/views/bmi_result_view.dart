import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bmi_states/cubits/bmi_cubit/bmi_cubit.dart';
import 'package:bmi_states/cubits/bmi_cubit/bmi_states.dart';

class BmiResultView extends StatelessWidget {
  const BmiResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('النتيجة')),
      body: Center(
        child: BlocConsumer<BmiCubit, BmiStates>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is BmiResultState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.bmiValue.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.bmiClassification,
                    style: const TextStyle(fontSize: 24, color: Colors.blueGrey),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      context.read<BmiCubit>().reset();
                      Navigator.pop(context);
                    },
                    child: const Text('إعادة الحساب'),
                  ),
                ],
              );
            }
            return const Text('لا توجد بيانات متاحة');
          },
        ),
      ),
    );
  }
}