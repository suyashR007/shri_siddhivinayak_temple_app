import 'package:material_ui/material_ui.dart';

class NoticeOverviewScreen extends StatefulWidget {
  const NoticeOverviewScreen({super.key});

  @override
  State<NoticeOverviewScreen> createState() => _NoticeOverviewScreenState();
}

class _NoticeOverviewScreenState extends State<NoticeOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Notice Overview')));
  }
}
