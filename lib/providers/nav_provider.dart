import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:tickets_2022/pages/events_list_page.dart';
import 'package:tickets_2022/pages/tickets_list_page.dart';
import 'package:tickets_2022/pages/record_page.dart';

class NavProvider extends GetxController {
  final RxInt navIndex = 0.obs;

  final Rxn<Widget> _customWidget = Rxn<Widget>();

  void toPage(int newIndex) {
    _customWidget.value = null;
    navIndex.value = newIndex;
  }

  void setView(Widget? widget) {
    _customWidget.value = widget;
  }

  Widget get currentWidget {
    final override = _customWidget.value;
    if (override != null) return override;

    switch (navIndex.value) {
      case 1:
        return const TicketsListPage();
      case 2:
        return const RecordPage();
      case 0:
      default:
        return const EventsListPage();
    }
  }
}
