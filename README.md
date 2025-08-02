# Robot Controller 🤖

A Flutter mobile application for controlling a two-servo robot via Bluetooth with recording and playback capabilities.

## Overview

This project demonstrates real-time robot control through a mobile interface, featuring Bluetooth communication, servo motor control, and movement recording/playback functionality. Built as a portfolio piece showcasing mobile development, hardware integration, and state management patterns.

## ✨ Features

- **Real-time Control**: Dual vertical sliders for precise servo positioning (0-180°)
- **Bluetooth Integration**: Wireless communication with Arduino-based robots
- **Movement Recording**: Capture servo positions at 41ms intervals
- **Playback System**: Loop recorded movements with original timing
- **Responsive UI**: Clean, intuitive interface optimized for mobile devices

## 🛠 Tech Stack

- **Flutter** - Cross-platform mobile framework
- **Provider** - State management pattern
- **Flutter Blue** - Bluetooth Low Energy communication
- **Dart** - Programming language

## 🔧 Hardware Requirements

- Arduino with Bluetooth module (tested with DFRobot Bluno)
- Two servo motors
- Mobile device with Bluetooth capability

## 📱 App Interface

The app features a horizontal layout with:
- Left servo control slider
- Recording controls (REC/STOP/PLAY buttons)  
- Right servo control slider

## 🚀 Getting Started

### Prerequisites
- Flutter SDK installed
- Android Studio or VS Code with Flutter extensions
- Physical device or emulator with Bluetooth support

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd robot
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 🔌 Hardware Setup

The app connects to devices named "Bluno" using specific Bluetooth UUIDs:
- Service: `0000dfb0-0000-1000-8000-00805f9b34fb`
- Characteristic: `0000dfb1-0000-1000-8000-00805f9b34fb`

Commands are sent in the format: `"P <left_position> <right_position>\r\n"`

## 🎯 Project Goals

This project showcases:
- Mobile app development with Flutter
- Hardware integration and IoT communication
- Real-time control systems
- State management in mobile applications
- Bluetooth protocol implementation

## 📄 License

This project is open source and available under the MIT License.
