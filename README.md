# Auto Line 🚗

A smart Flutter-based automation system for car cleaning shops. **Auto Line** enables streamlined car wash operations by automating the cleaning process when customers select their preferred package.

---

## 📸 Screenshots

### Home Screen - Package Selection
![Home Screen](./github_assets/s1.png)
*User-friendly interface to start the car wash process*

### Service Packages
![Packages View](./github_assets/s2.png)
*Detailed view of available cleaning packages and pricing*

---

## ✨ Features

### 🎯 Core Functionality
- **Package Selection**: Intuitive package browsing and selection interface
- **Automated Cleaning**: One-tap start of cleaning sequences based on selected package
- **Hardware Integration**: Serial communication with Arduino/microcontroller for equipment control
- **Real-time Monitoring**: Live status updates during cleaning operations

### 🚀 User Experience
- **Intuitive UI/UX**: Simplified interaction for quick package selection
- **Visual Feedback**: Real-time progress indicators and operation status
- **Responsive Design**: Optimized for single-device deployment
- **Error Handling**: Clear error messages and recovery options

### ⚙️ Automation & Control
- **Serial Communication**: Direct hardware control via serial protocol
- **Automated Sequences**: Pre-configured cleaning routines per package
- **System Status**: Real-time hardware status and sensor monitoring
- **Safety Features**: Emergency stop and system protection mechanisms

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: [Flutter](https://flutter.dev/) - Cross-platform UI toolkit
- **Language**: Dart
- **State Management**: [Provider](https://pub.dev/packages/provider) / GetX / Riverpod (see pubspec.yaml)

### Hardware Integration
- **Serial Communication**: [usb_serial](https://pub.dev/packages/usb_serial) / [flutter_serial_port](https://pub.dev/packages/flutter_serial_port)
- **Protocol**: Custom serial protocol for hardware control
- **Microcontroller**: Arduino/PLC-based control system

### Development
- **IDE**: Android Studio / VS Code with Flutter extension
- **Build Tool**: Flutter CLI
- **Package Manager**: Pub

---

## 📋 Requirements

- **Flutter SDK**: 3.0.0 or higher
- **Dart**: 2.17 or higher
- **Android API Level**: 21 (Android 5.0) or higher
- **Hardware**: USB serial connection to control system
- **Device**: Android device with USB-Serial support
