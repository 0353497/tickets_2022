import 'package:flutter/material.dart';

class RecordPage extends StatelessWidget {
  const RecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Records')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {}, child: Text("Voice Record")),
                ElevatedButton(onPressed: () {}, child: Text("Voice play")),
                ElevatedButton(onPressed: () {}, child: Text("Submit")),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Text("Audios List"),
                ListTile(
                  title: Text("Audio 1"),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.play_arrow),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
