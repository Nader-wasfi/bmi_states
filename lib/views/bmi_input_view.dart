import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bmi_states/cubits/bmi_cubit/bmi_cubit.dart';
import 'package:bmi_states/cubits/bmi_cubit/bmi_states.dart';
import 'package:bmi_states/views/bmi_result_view.dart';

class BmiInputView extends StatelessWidget {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  BmiInputView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حاسبة كتلة الجسم (BMI)')),
      body: BlocListener<BmiCubit, BmiStates>(
        listener: (context, state) {
          if (state is BmiWarningState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('برجاء إدخال بيانات منطقية يا بطل!'),
                backgroundColor: Colors.orange,
              ),
            );
          } else if (state is BmiResultState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BmiResultView()),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'الوزن (كيلو جرام)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'الطول (سم)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'العمر (بالسنوات)'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  double? weight = double.tryParse(weightController.text);
                  double? height = double.tryParse(heightController.text);
                  int? age = int.tryParse(ageController.text);

                  if (weight != null && height != null && age != null) {
                    context.read<BmiCubit>().calculateBmi(
                          weight: weight,
                          height: height,
                          age: age,
                        );
                  }
                },
                child: const Text('احسب الآن'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}