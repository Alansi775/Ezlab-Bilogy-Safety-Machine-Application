import 'dart:async';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'speech_to_text.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  String receivedCommand = "";
  String statusMessage = "Press the button or speak a command";
  Map<String, bool> deviceStatus = {
    'UVlamb': false,
    'Light': false,
    'Fan': false,
    'Glass': false,
  };

  late stt.SpeechToText _speech;
  Timer? _resetTimer;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void processCommand(String command) {
    setState(() {
      receivedCommand = "Received: ${command.trim()}";
      _resetTimer?.cancel();
      _resetTimer = Timer(const Duration(seconds: 3), () {
        setState(() => receivedCommand = "");
      });
    });
    handleDeviceCommands(command.toLowerCase());
  }

  void handleDeviceCommands(String command) {
    if (command.contains("uvlamb")) {
      updateDeviceStatus(
          'UVlamb',
          command.contains("open") || command.contains("on"),
          "UVlamb is ${command.contains("open") || command.contains("on") ? 'Opened' : 'Closed'}"
      );
    }
    else if (command.contains("light")) {
      updateDeviceStatus(
          'Light',
          command.contains("on"),
          "Light is ${command.contains("on") ? 'On' : 'Off'}"
      );
    }
    else if (command.contains("fan")) {
      updateDeviceStatus(
          'Fan',
          command.contains("on"),
          "Fan is ${command.contains("on") ? 'On' : 'Off'}"
      );
    }
    else if (command.contains("glass up")) {
      updateDeviceStatus('Glass', true, "Glass is Up");
    }
    else if (command.contains("glass down")) {
      updateDeviceStatus('Glass', false, "Glass is Down");
    }
  }

  void updateDeviceStatus(String device, bool status, String message) {
    setState(() {
      deviceStatus[device] = status;
      statusMessage = message;
    });
    // Add Firebase update logic here if needed
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Home Control'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: receivedCommand.isNotEmpty
                      ? Text(
                    receivedCommand,
                    key: ValueKey(receivedCommand),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: 10),
                Text(statusMessage),
                const SizedBox(height: 20),
                SpeechToTextControl(
                  onCommandRecognized: (command) => processCommand(command),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: [
                _buildControlButton('UVlamb'),
                _buildControlButton('Light'),
                _buildControlButton('Fan'),
                _buildGlassControls(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton(String device) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () => updateDeviceStatus(
            device,
            !deviceStatus[device]!,
            "${device} is ${!deviceStatus[device]! ? 'On' : 'Off'}"
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: deviceStatus[device]! ? Colors.blue : Colors.grey,
        ),
        child: Text(
          '$device\n${deviceStatus[device]! ? 'ON' : 'OFF'}',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildGlassControls() {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => updateDeviceStatus('Glass', true, "Glass is Up"),
          child: const Text('Glass Up'),
        ),
        ElevatedButton(
          onPressed: () => updateDeviceStatus('Glass', false, "Glass is Down"),
          child: const Text('Glass Down'),
        ),
      ],
    );
  }
}