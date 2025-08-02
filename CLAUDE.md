# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter mobile application that controls a robot via Bluetooth. The app connects to a "Bluno" device (Arduino with Bluetooth) to control two servo motors and includes functionality for recording and playing back servo movements.

## Common Commands

### Development
- `flutter run` - Run the app on connected device/emulator
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build iOS app
- `flutter test` - Run unit tests
- `flutter analyze` - Analyze code for issues
- `flutter clean` - Clean build artifacts
- `flutter pub get` - Install dependencies

### Testing
- `flutter test test/widget_test.dart` - Run specific test file

## Architecture

### Core Components

**Robot Model (`lib/robot.dart`)**
- Central state management using `ChangeNotifier` pattern
- Handles Bluetooth communication with "Bluno" device
- Manages servo positions (left/right, 0-180 degrees)
- Implements recording/playback functionality using periodic streams
- Uses specific Bluetooth UUIDs for DFRobot Bluno communication

**Main UI (`lib/main.dart`)**
- Provider pattern for state management
- Single-screen app with horizontal layout:
  - Two vertical sliders for servo control
  - REC/STOP/PLAY buttons for recording functionality
- Custom `VerticalSlider` widget using rotated standard Slider

**Key Dependencies**
- `provider: ^3.1.0` - State management
- `flutter_blue: ^0.6.2` - Bluetooth communication
- `tuple: ^1.0.2` - Data structures for recording

### Bluetooth Communication
- Connects to devices named "Bluno"
- Service UUID: `0000dfb0-0000-1000-8000-00805f9b34fb`
- Characteristic UUID: `0000dfb1-0000-1000-8000-00805f9b34fb`
- Command format: `"P <left_position> <right_position>\r\n"`

### Recording System
- Records servo positions at 41ms intervals (Constants.FRAME_RATE)
- Stores as List of Tuple2<int,int> representing left/right positions
- Playback loops through recorded positions at same interval