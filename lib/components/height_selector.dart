import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/core/text_style.dart';

class HeightSelector extends StatelessWidget {
  final double valueHeightSelector;
  final ValueChanged<double> onHeightChanged;

  const HeightSelector({
    super.key,
    required this.valueHeightSelector,
    required this.onHeightChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.acent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            const Text('ALTURA', style: AppTextStyles.bodyText),
            Text(
              '${valueHeightSelector.toStringAsFixed(0)} cm',
              style: AppTextStyles.bodyText,
            ),
            Slider(
              value: valueHeightSelector,
              onChanged: onHeightChanged,
              min: 150,
              max: 220,
              divisions: 70,
              label: valueHeightSelector.toStringAsFixed(0),
              activeColor: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
