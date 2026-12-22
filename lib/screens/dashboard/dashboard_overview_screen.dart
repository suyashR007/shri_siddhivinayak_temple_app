import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/cards/aarti_overview_card.dart';

class DashboardOverviewScreen extends StatefulWidget {
  const DashboardOverviewScreen({super.key});

  @override
  State<DashboardOverviewScreen> createState() =>
      _DashboardOverviewScreenState();
}

class _DashboardOverviewScreenState extends State<DashboardOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Overview'),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.notificationOverview),
            icon: const Icon(Icons.notifications),
          ),
        ],
      ),
      body: ListView(
        children: List.generate(
          10,
          (index) =>
              AartiOverviewCard(date: DateTime.now(), name: 'Suyash Rane'),
        ),
      ),
    );
  }
}
