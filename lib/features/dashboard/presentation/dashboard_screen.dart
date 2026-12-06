import 'package:material_ui/material_ui.dart';

/// Placeholder screen for profitability KPIs and unit economics.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RodaSaldo')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Profitability dashboard ready for Sprint 3.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
