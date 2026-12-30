import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/core/text_style.dart';

class GenderSelector extends StatelessWidget {
  final String? selectedGender;
  final ValueChanged<String> onGenderSelected;

  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onGenderSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _GenderOption(
            label: 'Hombre',
            imageAsset: 'assets/images/male.png',
            isSelected: selectedGender == 'Hombre',
            onTap: () => onGenderSelected('Hombre'),
            padding: const EdgeInsets.only(
              bottom: 16,
              top: 16,
              right: 8,
              left: 16,
            ),
          ),
        ),
        Expanded(
          child: _GenderOption(
            label: 'Femenino',
            imageAsset: 'assets/images/female.png',
            isSelected: selectedGender == 'Mujer',
            onTap: () => onGenderSelected('Mujer'),
            padding: const EdgeInsets.only(
              top: 16,
              bottom: 16,
              right: 16,
              left: 8,
            ),
          ),
        ),
      ],
    );
  }
}

class _GenderOption extends StatelessWidget {
  final String label;
  final String imageAsset;
  final bool isSelected;
  final VoidCallback onTap;
  final EdgeInsets padding;

  const _GenderOption({
    required this.label,
    required this.imageAsset,
    required this.isSelected,
    required this.onTap,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.backgroundComponentsSelected
                : AppColors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Image.asset(imageAsset, height: 100),
                const SizedBox(height: 8),
                Text(label.toUpperCase(), style: AppTextStyles.bodyText),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
