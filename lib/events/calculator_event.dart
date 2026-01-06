abstract class CalculatorEvent {}

class AddEvent extends CalculatorEvent {
  final int a, b;
  AddEvent(this.a, this.b);
}

class SubtractEvent extends CalculatorEvent {
  final int a, b;
  SubtractEvent(this.a, this.b);
}

class MultiplyEvent extends CalculatorEvent {
  final int a, b;
  MultiplyEvent(this.a, this.b);
}

class DivideEvent extends CalculatorEvent {
  final int a, b;
  DivideEvent(this.a, this.b);
}

class ResetEvent extends CalculatorEvent {}
