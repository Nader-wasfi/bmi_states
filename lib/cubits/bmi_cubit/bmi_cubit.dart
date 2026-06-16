import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bmi_states/cubits/bmi_cubit/bmi_states.dart';

class BmiCubit extends Cubit<BmiStates> {
  BmiCubit() : super(BmiInitialState());

  void calculateBmi({required double weight, required double height, required int age}) {
    if (weight < 10 || age < 5) {
      emit(BmiWarningState());
      return;
    }

    double heightInMeters = height / 100;
    double bmi = weight / (heightInMeters * heightInMeters);
    String classification;

    if (bmi < 18.5) {
      classification = "وزن أقل من الطبيعي";
    } else if (bmi >= 18.5 && bmi < 24.9) {
      classification = "وزن طبيعي";
    } else if (bmi >= 25 && bmi < 29.9) {
      classification = "وزن زائد";
    } else {
      classification = "سمنة";
    }

    emit(BmiResultState(bmiValue: bmi, bmiClassification: classification));
  }

  void reset() {
    emit(BmiInitialState());
  }
}