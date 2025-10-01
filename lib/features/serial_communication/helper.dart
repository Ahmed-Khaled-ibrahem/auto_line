import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_serial_communication/flutter_serial_communication.dart';
import 'package:flutter_serial_communication/models/device_info.dart';

class SerialHelper {
  final FlutterSerialCommunication _serial = FlutterSerialCommunication();
  final StreamController<String> _messageController =
  StreamController<String>.broadcast();

  List<DeviceInfo> devices = [];
  bool connected = false;
  String _buffer = "";

  Stream<String> get messages => _messageController.stream;

  Future<void> init() async {
    devices = await _serial.getAvailableDevices();

    EventChannel eventChannel = _serial.getSerialMessageListener();
    eventChannel.receiveBroadcastStream().listen((event) {
      List<int> bytes = List<int>.from(event);
      String chunk = utf8.decode(bytes);

      _buffer += chunk;
      // Check if we have a full line (ending with \n)
      int index;
      while ((index = _buffer.indexOf("\n")) != -1) {
        String line = _buffer.substring(0, index).trim();
        _buffer = _buffer.substring(index + 1);
        debugPrint("📩 Full message: $line");
        _messageController.add(line);
      }
    });

    connect(devices.first);
  }

  Future<bool> connect(DeviceInfo device, {int baudRate = 9600}) async {
    connected = await _serial.connect(device, baudRate);
    return connected;
  }

  Future<bool> send(String message) async {
    Uint8List bytes = Uint8List.fromList(message.codeUnits);
    return _serial.write(bytes);
  }

  Future<void> dispose() async {
    await _messageController.close();
  }
}

class SerialCommands{
  static String button1Click = 'command,1\n';
  static String button2Click = 'command,2\n';
  static String button3Click = 'command,3\n';
  static String button4Click = 'command,4\n';
}