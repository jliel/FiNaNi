import "package:material_ui/material_ui.dart";

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FiNaNi")),
      body: const Center(child: Text("FiNaNi CArds Screen ")),
    );
  }
}
