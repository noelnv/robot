import 'package:flutter/foundation.dart';

import 'constants.dart';


class Robot with ChangeNotifier {
  int _servoPositionLeft = Constants.SERVO_DEFAULT;
  int _servoPositionRight = Constants.SERVO_DEFAULT;

  int get servoPositionLeft => _servoPositionLeft;

  set servoPositionLeft(int value) {
    _servoPositionLeft = _constrain(value);
    print("LEFT $_servoPositionLeft");
    notifyListeners();
  }

  int get servoPositionRight => _servoPositionRight;

  set servoPositionRight(int value) {
    _servoPositionRight = _constrain(value);
    print("RIGHT $_servoPositionRight");
    notifyListeners();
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
}
