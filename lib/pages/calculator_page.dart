import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/calculator_bloc.dart';
import '../events/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorPage extends StatelessWidget {
  CalculatorPage({super.key});

  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(centerTitle: true, title: const Text("Calculator")),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _aController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Angka 1',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _bController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Angka 2',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: _buildButton(context, "+")),
                const SizedBox(width: 8),
                Expanded(child: _buildButton(context, "-")),
                const SizedBox(width: 8),
                Expanded(child: _buildButton(context, "×")),
                const SizedBox(width: 8),
                Expanded(child: _buildButton(context, "÷")),
              ],
            ),

            const SizedBox(height: 10),

            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                if (state is CalculatorResult) {
                  return Expanded(
                    child: Text(
                      "${state.result}",
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                }
                return Expanded(
                  child: const Text("HASIL", style: TextStyle(fontSize: 18)),
                );
              },
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      _aController.clear();
                      _bController.clear();
                      context.read<CalculatorBloc>().add(ResetEvent());
                    },
                    child: const Text("Reset"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String symbol) {
    return ElevatedButton(
      onPressed: () {
        final int a = int.tryParse(_aController.text) ?? 0;
        final int b = int.tryParse(_bController.text) ?? 0;

        switch (symbol) {
          case "+":
            context.read<CalculatorBloc>().add(AddEvent(a, b));
            break;
          case "-":
            context.read<CalculatorBloc>().add(SubtractEvent(a, b));
            break;
          case "×":
            context.read<CalculatorBloc>().add(MultiplyEvent(a, b));
            break;
          case "÷":
            context.read<CalculatorBloc>().add(DivideEvent(a, b));
            break;
        }
      },
      child: Text(symbol),
    );
  }
}
