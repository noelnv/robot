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
            VerticalSlider(true, (int leftServoValue) {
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
            VerticalSlider(false, (int rightServoValue) {
              robot.servoPositionRight = rightServoValue;
            }),
          ],
        ));
  }
}

class VerticalSlider extends StatefulWidget {
  final bool _left;
  final Function _valueChangedListener;

  VerticalSlider(this._left, this._valueChangedListener);

  @override
  State<StatefulWidget> createState() {
    return VerticalSliderState();
  }

}

class VerticalSliderState extends State<VerticalSlider> {
  VerticalSliderState();
  @override
  Widget build(BuildContext context) {
    final robot = Provider.of<Robot>(context);
    return RotatedBox(
        quarterTurns: 1,
        child: Slider(
            onChanged: (double value) {
              setState(() {
                widget._valueChangedListener(value.toInt());
              });
            },
            max: Constants.SERVO_MAX.toDouble(),
            min: Constants.SERVO_MIN.toDouble(),
            value: widget._left ? robot.servoPositionLeft.toDouble() : robot.servoPositionRight.toDouble()
        ));
  }
}
