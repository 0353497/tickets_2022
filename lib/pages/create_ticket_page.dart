import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tickets_2022/models/ticket.dart';
import 'package:tickets_2022/providers/nav_provider.dart';
import 'package:uuid/v1.dart';

class CreateTicketPage extends StatefulWidget {
  const CreateTicketPage({super.key});

  @override
  State<CreateTicketPage> createState() => _CreateTicketPageState();
}

class _CreateTicketPageState extends State<CreateTicketPage> {
  late SharedPreferences prefs;

  final NavProvider _navProvider = Get.find<NavProvider>();
  @override
  void initState() {
    super.initState();
    _init();
  }

  bool isOpeningCermony = false;
  final TextEditingController nameController = TextEditingController();

  XFile? selectedimage;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Ticket Create"),
          Column(
            children: [
              DropdownButton<bool>(
                value: isOpeningCermony,
                items: [
                  DropdownMenuItem(
                    value: false,
                    child: Text("Closing Ceremony"),
                  ),
                  DropdownMenuItem(
                    value: true,
                    child: Text("Opening Ceremony"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    if (value == null) return;
                    isOpeningCermony = value;
                  });
                },
              ),
              TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: "Input your name"),
              ),
              ElevatedButton(
                onPressed: () async {
                  selectedimage = await ImagePicker().pickImage(
                    source: ImageSource.gallery,
                  );
                  setState(() {});
                },
                child: Text("choose one picture"),
              ),
              selectedimage != null
                  ? SizedBox(
                      height: Get.height / 4,
                      width: double.maxFinite,
                      child: Image.file(File(selectedimage!.path)),
                    )
                  : SizedBox.shrink(),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedimage == null) return;
              if (nameController.value.isBlank ?? true) return;
              final List<String> tickets = prefs.getStringList("tickets") ?? [];
              tickets.add(
                jsonEncode(
                  Ticket(
                    type: isOpeningCermony
                        ? "Opening Cermony"
                        : "Closing Ceremony",
                    img: selectedimage!.path,
                    audianceName: nameController.value.text,
                    ticketTime: isOpeningCermony
                        ? DateTime.now()
                        : DateTime.now().add(7.hours),
                    seat: "A6 Row3 Collum4",
                    id: UuidV1().generate(),
                    isOpening: isOpeningCermony,
                  ).toJson(),
                ),
              );
              prefs.setStringList("tickets", tickets);
              _navProvider.toPage(1);
            },
            child: Text("Create"),
          ),
        ],
      ),
    );
  }

  void _init() async {
    prefs = await SharedPreferences.getInstance();
  }
}
