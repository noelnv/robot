import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_blue/flutter_blue.dart';

import 'constants.dart';

class Robot with ChangeNotifier {
  int _servoPositionLeft = Constants.SERVO_DEFAULT;
  int _servoPositionRight = Constants.SERVO_DEFAULT;
  BluetoothCharacteristic _serial;

  int get servoPositionLeft => _servoPositionLeft;

  set servoPositionLeft(int value) {
    int newPosition = _constrain(value);
    if (_servoPositionLeft != newPosition) {
      _servoPositionLeft = _constrain(value);
      print("LEFT $_servoPositionLeft");
      notifyListeners();
      write("LEFT $_servoPositionLeft\r\n");
    }
  }

  int get servoPositionRight => _servoPositionRight;

  set servoPositionRight(int value) {
    int newPosition = _constrain(value);
    if (_servoPositionRight != newPosition) {
      _servoPositionRight = _constrain(value);
      print("RIGHT $_servoPositionRight");
      notifyListeners();
      write("RIGHT $_servoPositionRight\r\n");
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
    FlutterBlue flutterBlue = FlutterBlue.instance;
    StreamSubscription<ScanResult> scanSubscription;
    flutterBlue.isScanning.listen((isScanning) {
      if (!isScanning) {
        scanSubscription = flutterBlue
            .scan(timeout: Duration(seconds: 30))
            .listen((scanResult) async {
          // do something with scan result
          var device = scanResult.device;
          if (device.name == "Bluno") {
            scanSubscription.cancel();
            await device.connect();
            List<BluetoothService> services = await device.discoverServices();
            services.forEach((service) async {
              if (service.uuid ==
                  Guid("0000dfb0-0000-1000-8000-00805f9b34fb")) {
                for (BluetoothCharacteristic c in service.characteristics) {
                  if (c.uuid == Guid("0000dfb1-0000-1000-8000-00805f9b34fb")) {
                    _serial = c;
                  }
                }
              }
            });
          }
        });
      }
    });
  }

  void write(String command) async {
    if (_serial != null) {
      try {
        await _serial.write(utf8.encode(command));
      } catch (e) {
        print(e);
      }
    }
  }
}
