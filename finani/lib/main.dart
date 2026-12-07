import 'package:material_ui/material_ui.dart';
void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('¡Hola Flutter!'),
        ),
      ),
    );
  }
}