import 'package:material_ui/material_ui.dart';

enum BmiCategory { bajo, normal, sobrepeso, obesidad }

class BmiResult {
  final double value;
  final BmiCategory category;
  final String label;
  final String description;
  final Color color;

  const BmiResult({
    required this.value,
    required this.category,
    required this.label,
    required this.description,
    required this.color,
  });
}

class BmiCalculator {
  const BmiCalculator._();

  static BmiResult calculate({required double heightCm, required int weightKg}) {
    final heightM = heightCm / 100;
    final value = weightKg / (heightM * heightM);
    return BmiResult(
      value: value,
      category: _categoryFor(value),
      label: _labelFor(value),
      description: _descriptionFor(value),
      color: _colorFor(value),
    );
  }

  static BmiCategory _categoryFor(double value) {
    if (value < 18.5) return BmiCategory.bajo;
    if (value < 24.9) return BmiCategory.normal;
    if (value < 29.99) return BmiCategory.sobrepeso;
    return BmiCategory.obesidad;
  }

  static String _labelFor(double value) {
    return switch (value) {
      < 18.5 => 'BAJO',
      < 24.9 => 'NORMAL',
      < 29.99 => 'SOBREPESO',
      _ => 'OBESIDAD',
    };
  }

  static String _descriptionFor(double value) {
    return switch (value) {
      < 18.5 => 'Debes alimentarte mejor',
      < 24.9 => 'Sigue asi tu peso es ideal',
      < 29.99 => 'Debes mejorar tu alimentación',
      _ => 'Cuidar tu salud es importante no la descuides',
    };
  }

  static Color _colorFor(double value) {
    return switch (value) {
      < 18.5 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.99 => Colors.orange,
      _ => Colors.red,
    };
  }
}
