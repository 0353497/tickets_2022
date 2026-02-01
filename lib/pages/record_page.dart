import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class RecordPage extends StatefulWidget {
  const RecordPage({super.key});

  @override
  State<RecordPage> createState() => _RecordPageState();
}

class _RecordPageState extends State<RecordPage> {
  final RecordConfig recordConfig = RecordConfig();
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool isRecording = false;
  String _recordedPath = "";
  final AudioPlayer _player = AudioPlayer();
  List<String> recoredAudios = [];
  bool isDoneRecording = false;

  @override
  void dispose() {
    _audioRecorder.dispose();
    _player.dispose();
    super.dispose();
  }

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
                ElevatedButton(
                  onPressed: () async {
                    if (isRecording) {
                      final outputResource = await _audioRecorder.stop();
                      if (outputResource == null) return;
                      _recordedPath = outputResource;
                      setState(() {
                        isRecording = false;
                        isDoneRecording = true;
                      });
                      return;
                    } else if (await _audioRecorder.hasPermission()) {
                      final dir = await getApplicationCacheDirectory();
                      final filePath =
                          '${dir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
                      await _audioRecorder.start(recordConfig, path: filePath);

                      setState(() {
                        isRecording = true;
                        _recordedPath = filePath;
                        isDoneRecording = false;
                      });
                    }
                  },
                  child: Text(isRecording ? "Stop Recoding" : "Voice Record"),
                ),
                ElevatedButton(
                  onPressed: !isDoneRecording
                      ? null
                      : () async {
                          if (_recordedPath.isEmpty) return;
                          await _player.setFilePath(_recordedPath);
                          await _player.play();
                        },
                  child: Text("Voice play"),
                ),
                ElevatedButton(
                  onPressed: isDoneRecording
                      ? () {
                          setState(() {
                            recoredAudios.add(_recordedPath);
                          });
                          _recordedPath = "";
                          isDoneRecording = false;
                          isRecording = false;
                          Get.dialog(Dialog(child: Text("Submit Succesfully")));
                        }
                      : null,
                  child: Text("Submit"),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Text("Audios List"),
                Expanded(
                  child: ListView.builder(
                    itemCount: recoredAudios.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () async {
                          await _player.setFilePath(recoredAudios[index]);
                          _player.play();
                        },
                        title: Text("${index + 1}"),
                        trailing: Icon(Icons.play_arrow),
                      );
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
}
