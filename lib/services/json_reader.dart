import 'dart:convert';

import 'package:flutter/services.dart';

class JsonReader {
  static Future<List> readData() async {
    final json = await rootBundle.loadString('assets/data/events_data.json');
    return await jsonDecode(json);
  }
}
