abstract class BmiStates {}

class BmiInitialState extends BmiStates {}

class BmiResultState extends BmiStates {
  final double bmiValue;
  final String bmiClassification;

  BmiResultState({required this.bmiValue, required this.bmiClassification});
}

class BmiWarningState extends BmiStates {}