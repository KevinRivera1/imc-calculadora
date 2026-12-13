import 'package:material_ui/material_ui.dart';
import 'package:mi_primera_calculadora/core/app_colors.dart';
import 'package:mi_primera_calculadora/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora',
      home: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.acent,
          foregroundColor: Colors.white,
          title: Text('Mi Calculadora'),
          actions: [IconButton(onPressed: () {}, icon: Icon(Icons.refresh))],
        ),
        body: HomeScreen(),
      ),
    );
  }
}
