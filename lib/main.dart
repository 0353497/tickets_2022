import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:tickets_2022/providers/nav_provider.dart';

void main() async {
  runApp(const MainApp());
  initQuickActions();
}

void initQuickActions() {
  QuickActions().setShortcutItems([
    const ShortcutItem(
      type: "events",
      localizedTitle: "Events",
      icon: "ic_launcher",
    ),
    const ShortcutItem(
      type: "tickets",
      localizedTitle: "Tickets",
      icon: "ic_launcher",
    ),
    const ShortcutItem(
      type: "record",
      localizedTitle: "Records",
      icon: "ic_launcher",
    ),
  ]);
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final NavProvider navProvider = Get.put(NavProvider());

  @override
  void initState() {
    super.initState();
    QuickActions().initialize((shortcutType) {
      switch (shortcutType) {
        case "events":
          navProvider.toPage(0);
          break;
        case "tickets":
          navProvider.toPage(1);
          break;
        case "record":
          navProvider.toPage(2);
          break;
        default:
          navProvider.toPage(0);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: Scaffold(
        body: Obx(() => navProvider.currentWidget),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            currentIndex: navProvider.navIndex.value,
            onTap: (value) {
              navProvider.toPage(value);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
              BottomNavigationBarItem(
                icon: Icon(Icons.confirmation_num),
                label: 'Tickets',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.fiber_manual_record),
                label: 'Records',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
