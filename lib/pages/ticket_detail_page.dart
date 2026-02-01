import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:intl/intl.dart';
import 'package:screenshot/screenshot.dart';
import 'package:tickets_2022/models/ticket.dart';

class TicketDetailPage extends StatefulWidget {
  const TicketDetailPage({super.key, required this.ticket});
  final Ticket ticket;

  @override
  State<TicketDetailPage> createState() => _TicketDetailPageState();
}

class _TicketDetailPageState extends State<TicketDetailPage> {
  final ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        spacing: 24,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Ticket Details"),
          Screenshot(
            controller: screenshotController,
            child: Container(
              height: Get.height / 4 * 2,
              width: double.maxFinite,
              color: Colors.grey.shade300,
              child: Column(
                children: [
                  Flexible(
                    flex: 1,
                    child: Image.file(
                      width: double.maxFinite,
                      File(widget.ticket.img),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Ticket type: ${widget.ticket.type}"),
                        Text("Audienc's name: ${widget.ticket.audianceName}"),
                        Text(
                          "Time: ${DateFormat("YYYY-MM-DD HH:MM").format(widget.ticket.ticketTime)}",
                        ),
                        Text("Seat: ${widget.ticket.seat}"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final bytes = await screenshotController.capture();
              if (bytes == null) return;
              final result = await ImageGallerySaverPlus.saveImage(bytes);
              //save image to Gallery imageBytes can't null return Map type for example:{"isSuccess":true, "filePath":String?}
              if (result['isSuccess'] == true) {
                Get.snackbar("Save Succesfully", "");
              }
            },
            child: Text("Download"),
          ),
        ],
      ),
    );
  }
}
