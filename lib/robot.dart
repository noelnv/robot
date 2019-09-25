import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:tuple/tuple.dart';
import 'constants.dart';

class Robot with ChangeNotifier {
  int _servoPositionLeft = Constants.SERVO_DEFAULT;
  int _servoPositionRight = Constants.SERVO_DEFAULT;
  BluetoothCharacteristic _serial;
  StreamSubscription _recording;
  List<Tuple2<int,int>> _tape = List();

  StreamSubscription _playback;

  int get servoPositionLeft => _servoPositionLeft;

  set servoPositionLeft(int value) {
    int newPosition = _constrain(value);
    if (_servoPositionLeft != newPosition) {
      _servoPositionLeft = _constrain(value);
      notifyListeners();
      write();
    }
  }

  int get servoPositionRight => _servoPositionRight;

  set servoPositionRight(int value) {
    int newPosition = _constrain(value);
    if (_servoPositionRight != newPosition) {
      _servoPositionRight = _constrain(value);
      notifyListeners();
      write();
    }
  }

  int _constrain(int value) {
    if (value < Constants.SERVO_MIN) {
      return Constants.SERVO_MIN;
    }
    if (value > Constants.SERVO_MAX) {
      return Constants.SERVO_MAX;
    }
    return value;
  }

  void doStuff() {
//    FlutterBlue flutterBlue = FlutterBlue.instance;
//    StreamSubscription<ScanResult> scanSubscription;
//    flutterBlue.isScanning.listen((isScanning) {
//      if (!isScanning) {
//        scanSubscription = flutterBlue
//            .scan(timeout: Duration(seconds: 30))
//            .listen((scanResult) async {
//          // do something with scan result
//          var device = scanResult.device;
//          if (device.name == "Bluno") {
//            scanSubscription.cancel();
//            await device.connect();
//            List<BluetoothService> services = await device.discoverServices();
//            services.forEach((service) async {
//              if (service.uuid ==
//                  Guid("0000dfb0-0000-1000-8000-00805f9b34fb")) {
//                for (BluetoothCharacteristic c in service.characteristics) {
//                  if (c.uuid == Guid("0000dfb1-0000-1000-8000-00805f9b34fb")) {
//                    _serial = c;
//                  }
//                }
//              }
//            });
//          }
//        });
//      }
//    });
  }

  void write() async {
    if (_serial != null) {
      try {
        final String cmd = "P $_servoPositionLeft $_servoPositionRight\r\n";
        await _serial.write(utf8.encode(cmd));
      } catch (e) {
        print(e);
      }
    }
  }

  void startRecording() {
    _recording = new Stream.periodic(new Duration(milliseconds: Constants.FRAME_RATE)).listen((_) {
      final tuple = Tuple2<int, int>(_servoPositionLeft, _servoPositionRight);
      _tape.add(tuple);
      print(_tape);
    });
  }

  void stopRecording() {
    if (_recording != null) {
      _recording.cancel();
    }
    if (_playback != null) {
      _playback.cancel();
    }
  }

  void playRecording() {
    int pos = 0;
    _playback = new Stream.periodic(new Duration(milliseconds: Constants.FRAME_RATE)).listen((_) {
      if(pos >= _tape.length){
        pos = 0;
      }
      final tuple = _tape[pos];
      print(tuple);
      this.servoPositionLeft = tuple.item1;
      this.servoPositionRight = tuple.item2;
      pos++;
    });
  }
}
