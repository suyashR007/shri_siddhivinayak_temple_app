import 'package:material_ui/material_ui.dart';

class NotificationOverviewScreen extends StatefulWidget {
  const NotificationOverviewScreen({super.key});

  @override
  State<NotificationOverviewScreen> createState() =>
      _NotificationOverviewScreenState();
}

class _NotificationOverviewScreenState
    extends State<NotificationOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Notification Overview')));
  }
}
