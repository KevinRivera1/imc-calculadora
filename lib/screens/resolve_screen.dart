import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/models/bmi_result.dart';

class ResolveScreen extends StatelessWidget {
  final double height;
  final int weight;

  const ResolveScreen({super.key, required this.height, required this.weight});

  @override
  Widget build(BuildContext context) {
    final result = BmiCalculator.calculate(heightCm: height, weightKg: weight);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Resultado'),
        backgroundColor: AppColors.acent,
        foregroundColor: Colors.white,
      ),
      body: BmiResultView(result: result, onFinish: () => Navigator.pop(context)),
    );
  }
}

class BmiResultView extends StatelessWidget {
  final BmiResult result;
  final VoidCallback onFinish;

  const BmiResultView({super.key, required this.result, required this.onFinish});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tu resultado',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 32),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.acent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        result.label,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: result.color,
                        ),
                      ),
                      Text(
                        '${result.value.toStringAsFixed(2)} peso',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        result.description,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onFinish,
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.secondary),
              ),
              child: const Text('Finalizar', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
