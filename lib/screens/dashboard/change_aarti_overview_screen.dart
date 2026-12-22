import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/cards/aarti_overview_card.dart';

class ChangeAartiOverviewScreen extends StatefulWidget {
  const ChangeAartiOverviewScreen({super.key});

  @override
  State<ChangeAartiOverviewScreen> createState() =>
      _ChangeAartiOverviewScreenState();
}

class _ChangeAartiOverviewScreenState extends State<ChangeAartiOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Aarti Overview')),
      body: ListView(
        children: List.generate(
          10,
          (index) => GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.viewAartiChangePeople),
            child: AartiOverviewCard(date: DateTime.now(), name: 'Suyash Rane'),
          ),
        ),
      ),
    );
  }
}
