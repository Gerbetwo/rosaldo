import 'package:material_ui/material_ui.dart';

/// Placeholder screen for fast fuel and categorized operating expense logging.
class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expenses & Fuel')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Fuel and expense logging ready for Sprint 2.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
