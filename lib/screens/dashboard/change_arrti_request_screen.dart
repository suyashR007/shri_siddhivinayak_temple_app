import 'package:material_ui/material_ui.dart';

class ChangeArrtiRequestScreen extends StatefulWidget {
  const ChangeArrtiRequestScreen({super.key});

  @override
  State<ChangeArrtiRequestScreen> createState() =>
      _ChangeArrtiRequestScreenState();
}

class _ChangeArrtiRequestScreenState extends State<ChangeArrtiRequestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Aarti Request')),
      body: const Center(child: Text('Change Aarti Request')),
    );
  }
}
