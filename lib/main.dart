import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants.dart';
import 'robot.dart';
import 'strings.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: Strings.appTitle,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: ChangeNotifierProvider<Robot>.value(
          value: Robot(),
          child: HomePage(),));
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final robot = Provider.of<Robot>(context);
    robot.doStuff();
    return Scaffold(
        appBar: AppBar(
          title: Text(Strings.appTitle),
        ),
        body: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            VerticalSlider(90, (int leftServoValue) {
              robot.servoPositionLeft = leftServoValue;
            }),
            MaterialButton(
              child: Text("REC"),
              onPressed: robot.startRecording,
            ),
            MaterialButton(
              child: Text("STOP"),
              onPressed: robot.stopRecording,
            ),
            MaterialButton(
              child: Text("PLAY"),
              onPressed: robot.playRecording,
            ),
            VerticalSlider(90, (int rightServoValue) {
              robot.servoPositionRight = rightServoValue;
            }),
          ],
        ));
  }
}

class VerticalSlider extends StatefulWidget {
  final int _defaultValue;
  final Function _valueChangedListener;

  VerticalSlider(this._defaultValue, this._valueChangedListener);

  @override
  State<StatefulWidget> createState() {
    return VerticalSliderState(_defaultValue.toDouble());
  }
}

class VerticalSliderState extends State<VerticalSlider> {
  double _sliderValue;


  VerticalSliderState(this._sliderValue);

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
        quarterTurns: 1,
        child: Slider(
            onChanged: (double value) {
              setState(() {
                _sliderValue = value;
                widget._valueChangedListener(value.toInt());
              });
            },
            max: Constants.SERVO_MAX.toDouble(),
            min: Constants.SERVO_MIN.toDouble(),
            value: _sliderValue));
  }
}
