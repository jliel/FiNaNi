import "package:material_ui/material_ui.dart";

import "screens/cards_screen.dart";

class FiNaNiApp extends StatelessWidget {
  const FiNaNiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FiNaNi",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 6, 236, 14),
        ),
        useMaterial3: true,
      ),
      home: const CardsScreen(),
    );
  }
}
