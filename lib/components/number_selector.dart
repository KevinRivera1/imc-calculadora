import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/core/text_style.dart';

class NumberSelector extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const NumberSelector({
    super.key,
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundComponentsSelected,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(title, style: AppTextStyles.bodyText),
            Text(value.toString(), style: AppTextStyles.bodyText),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: onIncrement,
                  heroTag: null,
                  shape: const CircleBorder(),
                  backgroundColor: AppColors.acent,
                  child: const Icon(Icons.add),
                ),
                const SizedBox(width: 16),
                FloatingActionButton(
                  onPressed: onDecrement,
                  heroTag: null,
                  shape: const CircleBorder(),
                  backgroundColor: AppColors.acent,
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
