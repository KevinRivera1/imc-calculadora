import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';

class ResolveScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ResolveScreen({super.key, required this.height, required this.weight});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolbarResolve(),
      body: bodyResolve(context),
    );
  }

  Padding bodyResolve(BuildContext context) {
    double fixedHeight = height / 100;
    double resultResolve = weight / (fixedHeight * fixedHeight);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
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
                        getTitleResultresolve(resultResolve),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: getColorResult(resultResolve),
                        ),
                      ),
                      Text(
                        '${resultResolve.toStringAsFixed(2)} peso',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        getDescriptionResult(resultResolve),
                        style: TextStyle(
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
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.secondary),
              ),
              child: Text('Finalizar', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  AppBar toolbarResolve() {
    return AppBar(
      title: Text('Resultado'),
      backgroundColor: AppColors.acent,
      foregroundColor: Colors.white,
    );
  }

  Color? getColorResult(double resultResolve) {
    return switch (resultResolve) {
      < 18.5 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.99 => Colors.orange,
      _ => Colors.red,
    };
  }

  String getTitleResultresolve(double resultResolve) {
    return switch (resultResolve) {
      < 18.5 => "BAJO",
      < 24.9 => "NORMAL",
      < 29.99 => "SOBREPESO",
      _ => "OBESIDAD",
    };
  }

  String getDescriptionResult(double resultResolve) {
    return switch (resultResolve) {
      < 18.5 => "Debes alimentarte mejor",
      < 24.9 => "Sigue asi tu peso es ideal",
      < 29.99 => "Debes mejorar tu alimentación",
      _ => "Cuidar tu salud es importante no la descuides",
    };
  }
}
