import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EventsDetailPage extends StatelessWidget {
  const EventsDetailPage({super.key, this.event});
  final dynamic event;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text("Event Details"),
        Column(
          children: [
            Text(event["eventTitle"]),
            Text("view count 0"),
            Row(
              children: [
                for (int i = 0; i < 3; i++)
                  Flexible(
                    child: InkWell(
                      onTap: () {
                        final int startIndex = i;
                        final PageController pageController = PageController(
                          initialPage: startIndex,
                        );

                        showDialog(
                          context: context,
                          builder: (_) {
                            return Dialog(
                              child: SizedBox(
                                height: Get.height / 2,
                                width: Get.width / 1.3,
                                child: PageView.builder(
                                  controller: pageController,
                                  itemCount: event["eventPictures"].length,
                                  itemBuilder: (_, idx) {
                                    return Image.asset(
                                      "assets/images/${event["eventPictures"][idx]}",
                                      fit: BoxFit.contain,
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Image.asset(
                        "assets/images/${event["eventPictures"][i]}",
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        Text(event["eventText"]),
      ],
    );
  }
}
