import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tickets_2022/models/ticket.dart';
import 'package:tickets_2022/pages/create_ticket_page.dart';
import 'package:tickets_2022/pages/ticket_detail_page.dart';
import 'package:tickets_2022/providers/nav_provider.dart';

class TicketsListPage extends StatefulWidget {
  const TicketsListPage({super.key});

  @override
  State<TicketsListPage> createState() => _TicketsListPageState();
}

class _TicketsListPageState extends State<TicketsListPage> {
  final NavProvider _navProvider = Get.find<NavProvider>();

  List<Ticket> tickets = [];
  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("Tickets List"),
                ElevatedButton(
                  onPressed: () {
                    _navProvider.setView(CreateTicketPage());
                  },
                  child: Text("Create a new ticket"),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 2,
            child: Column(
              children: [
                Text("Opening Ceremony Tickets"),
                Expanded(
                  child: ReorderableList(
                    itemBuilder: (context, index) {
                      final ticket = tickets
                          .where((ticket) => ticket.isOpening)
                          .toList()[index];
                      return InkWell(
                        key: ValueKey(ticket.id),
                        onTap: () {
                          _navProvider.setView(
                            TicketDetailPage(ticket: ticket),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(ticket.audianceName),
                            Text(ticket.seat),
                          ],
                        ),
                      );
                    },
                    itemCount: tickets
                        .where((ticket) => ticket.isOpening)
                        .length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        final openings = tickets
                            .where((t) => t.isOpening)
                            .toList();
                        final int insertIndex = newIndex > oldIndex
                            ? newIndex - 1
                            : newIndex;
                        final item = openings.removeAt(oldIndex);
                        openings.insert(insertIndex, item);
                        final closings = tickets
                            .where((t) => !t.isOpening)
                            .toList();
                        tickets = [...openings, ...closings];
                      });
                      saveTickets();
                    },
                  ),
                ),

                Text("Closing Ceremony Tickets"),
                Expanded(
                  child: ReorderableList(
                    itemBuilder: (context, index) {
                      final ticket = tickets
                          .where((ticket) => !ticket.isOpening)
                          .toList()[index];
                      return InkWell(
                        key: ValueKey(ticket.id),
                        onTap: () {
                          _navProvider.setView(
                            TicketDetailPage(ticket: ticket),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(ticket.audianceName),
                            Text(ticket.seat),
                          ],
                        ),
                      );
                    },
                    itemCount: tickets
                        .where((ticket) => !ticket.isOpening)
                        .length,
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        final closings = tickets
                            .where((t) => !t.isOpening)
                            .toList();
                        final int insertIndex = newIndex > oldIndex
                            ? newIndex - 1
                            : newIndex;
                        final item = closings.removeAt(oldIndex);
                        closings.insert(insertIndex, item);
                        final openings = tickets
                            .where((t) => t.isOpening)
                            .toList();
                        tickets = [...openings, ...closings];
                      });
                      saveTickets();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void init() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> prefTickets = prefs.getStringList("tickets") ?? [];
    setState(() {
      tickets = prefTickets
          .map((ticket) => Ticket.fromJson(jsonDecode(ticket)))
          .toList();
    });
  }

  void saveTickets() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> prefTickets = tickets
        .map((t) => jsonEncode(t.toJson()))
        .toList();
    await prefs.setStringList("tickets", prefTickets);
  }
}
