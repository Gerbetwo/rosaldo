import 'package:material_ui/material_ui.dart';

/// Placeholder screen for vehicle profile, settlement rules, and currency config.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Vehicle profile and owner/driver split settings ready for Sprint 1.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
