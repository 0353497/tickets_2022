import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:tickets_2022/pages/events_detail_page.dart';
import 'package:tickets_2022/providers/nav_provider.dart';
import 'package:tickets_2022/services/json_reader.dart';

class EventsListPage extends StatefulWidget {
  const EventsListPage({super.key});

  @override
  State<EventsListPage> createState() => _EventsListPageState();
}

class _EventsListPageState extends State<EventsListPage> {
  @override
  void initState() {
    super.initState();
    init();
  }

  final NavProvider _navProvider = Get.find<NavProvider>();

  Future<void> init() async {
    originalList = await JsonReader.readData();

    eventData = await JsonReader.readData();
    setState(() {});
  }

  List originalList = [];

  bool isLoading = true;

  List eventData = [];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: Get.height / 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Events"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          eventData = originalList;
                        });
                      },
                      child: Text("All"),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          eventData = originalList
                              .where((event) => !event["eventReadStatus"])
                              .toList();
                        });
                      },
                      child: Text("Unread"),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          eventData = originalList
                              .where((event) => event["eventReadStatus"])
                              .toList();
                        });
                      },
                      child: Text("Read"),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: eventData.length,
              itemBuilder: (context, index) {
                final event = eventData[index];
                return ListTile(
                  onTap: () {
                    _navProvider.setView(EventsDetailPage(event: event));
                  },
                  leading: Image.asset(
                    "assets/images/${event["eventPictures"].first}",
                  ),
                  title: Text(event["eventTitle"]),
                  subtitle: Text(
                    event["eventText"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Text(event["eventReadStatus"] ? "Read" : "Unread"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
