# 🔄 Flip Card View

A **smooth, customizable flip card library** for Flutter support for **horizontal & vertical flips**, and a clean API.

This package is useful for:
- Card UI
- Profile flip cards
- Quiz apps
- Payment / ID card previews
- Product detail flips

---

## ✨ Features

✅ Horizontal & Vertical flip support  
✅ Front & Back widget customization  
✅ Smooth animation with perspective  
✅ Rounded corners & shadow  
✅ Tap to flip  
✅ Lightweight & dependency-free  

---

## 📁 Project Structure
```
lib/
├── controller/
│ └── flip_card_controller.dart
├── src/
│ └── flip_card/
│ ├── flip_card_widget.dart
│ └── flip_direcation.dart
└── flip_card_view.dart
```
---

## 🎥 Demo
https://github.com/user-attachments/assets/6f40b70f-c745-46bd-b425-bdeda0923c1e

---
## 📥 Installation
### Add this to your pubspec.yaml:
```yaml
dependencies:
  flip_card_view:
    path:
      url: '.../flip_card_view/flip_card_view' ## your path
```
### Using GitHub (recommended during development)
```yaml
dependencies:
  flip_card_view:
    git:
      url: https://github.com/YOUR_USERNAME/flip_card_view.git
```
### Import the library:
```dart
import 'package:flip_card_view/flip_card_view.dart';
```
---

## 🚀 Usage
```
FlipCardWidget(
  front: Container(
    height: 200,
    width: 150,
    color: Colors.blue,
    alignment: Alignment.center,
    child: const Text(
      'FRONT',
      style: TextStyle(color: Colors.white, fontSize: 20),
    ),
  ),
  back: Container(
    height: 200,
    width: 150,
    color: Colors.orange,
    alignment: Alignment.center,
    child: const Text(
      'BACK',
      style: TextStyle(color: Colors.white, fontSize: 20),
    ),
  ),
);
```
## ⚙️ Customization
```
FlipCardWidget(
  front: frontWidget,
  back: backWidget,
  axis: FlipAxis.horizontal,   // horizontal / vertical
  side: FlipSide.forward,      // forward / reverse
  duration: Duration(milliseconds: 600),
  borderRadius: 16,
);
```
---
## 🛡️ Performance
- No rebuild-heavy logic
- Single AnimatedBuilder
- Lightweight & efficient
---
## 📄 License
### MIT License
```
Copyright (c) 2025 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy  
of this software and associated documentation files (the "Software"), to deal  
in the Software without restriction, including without limitation the rights  
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell  
copies of the Software, and to permit persons to whom the Software is  
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all  
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED **"AS IS"**, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR  
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,  
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```
