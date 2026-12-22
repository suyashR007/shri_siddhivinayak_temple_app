import 'package:material_ui/material_ui.dart';

class MyAartiDatesScreen extends StatefulWidget {
  const MyAartiDatesScreen({super.key});

  @override
  State<MyAartiDatesScreen> createState() => _MyAartiDatesScreenState();
}

class _MyAartiDatesScreenState extends State<MyAartiDatesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('My Aarti Dates')));
  }
}
