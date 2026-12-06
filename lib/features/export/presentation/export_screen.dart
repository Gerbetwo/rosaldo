import 'package:material_ui/material_ui.dart';

/// Placeholder screen for 4-sheet Excel export and native WhatsApp/Email sharing.
class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Export & Share')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Excel (.xlsx) export and WhatsApp/Email sharing ready for Sprint 2.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
