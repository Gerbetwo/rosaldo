import 'package:material_ui/material_ui.dart';

/// Placeholder screen for work shift tracking and odometer logging.
class ShiftsScreen extends StatelessWidget {
  const ShiftsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shifts')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Shift start/end and earnings logging ready for Sprint 2.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
