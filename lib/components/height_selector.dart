import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/core/text_style.dart';

class HeightSelector extends StatefulWidget {
  final double valueHeightSelector;
  final Function(double) onHeightChanged;
  const HeightSelector({
    super.key,
    required this.valueHeightSelector,
    required this.onHeightChanged,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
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
            Text('ALTURA', style: AppTextStyles.bodyText),
            Text(
              '${widget.valueHeightSelector.toStringAsFixed(0)} cm',
              style: AppTextStyles.bodyText,
            ),
            Slider(
              value: widget.valueHeightSelector,
              onChanged: (newHeight) {
                widget.onHeightChanged(newHeight);
              },
              min: 150,
              max: 220,
              divisions: 70,
              label: "${widget.valueHeightSelector}",
              activeColor: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
