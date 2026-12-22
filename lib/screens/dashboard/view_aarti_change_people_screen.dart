import 'package:material_ui/material_ui.dart';

class ViewAartiChangePeopleScreen extends StatefulWidget {
  const ViewAartiChangePeopleScreen({super.key});

  @override
  State<ViewAartiChangePeopleScreen> createState() =>
      _ViewAartiChangePeopleScreenState();
}

class _ViewAartiChangePeopleScreenState
    extends State<ViewAartiChangePeopleScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Aarti Change People')),
      body: ListView(
        children: List.generate(
          10,
          (index) => ListTile(
            title: Text('Suyash Rane'),
            subtitle: Text('10/05/2025'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.check)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.close)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
