import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'second_fading_screen.dart'; // <-- Import second screen

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fading Text Animation',
      home: FadingTextAnimation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FadingTextAnimation extends StatefulWidget {
  @override
  _FadingTextAnimationState createState() => _FadingTextAnimationState();
}

class _FadingTextAnimationState extends State<FadingTextAnimation> {
  bool _isVisible = true;
  bool _isDarkMode = false;
  Color _textColor = Colors.black;

  void toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  void setLightMode() {
    setState(() {
      _isDarkMode = false;
      _textColor = Colors.black;
    });
  }

  void setDarkMode() {
    setState(() {
      _isDarkMode = true;
      _textColor = Colors.white;
    });
  }

  void _openColorPicker() {
    Color selectedColor = _textColor;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Pick Text Color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: selectedColor,
              onColorChanged: (color) {
                selectedColor = color;
              },
              showLabel: true,
              pickerAreaHeightPercent: 0.7,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _textColor = selectedColor;
                });
                Navigator.of(context).pop();
              },
              child: Text('Select'),
            ),
          ],
        );
      },
    );
  }

  void navigateToSecondScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondFadingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: _isDarkMode ? Colors.grey[900] : Colors.blue,
        title: Text(
          'Fading Text Animation',
          style: TextStyle(
            color: _isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          // Color Picker Icon
          IconButton(
            icon: Icon(Icons.color_lens),
            color: _isDarkMode ? Colors.white : Colors.black,
            onPressed: _openColorPicker,
          ),
          // Light mode
          GestureDetector(
            onTap: setLightMode,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'assets/image1.png',
                width: 34,
                height: 44,
              ),
            ),
          ),
          // Dark mode
          GestureDetector(
            onTap: setDarkMode,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Image.asset(
                'assets/image2.png',
                width: 34,
                height: 44,
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: Duration(seconds: 1),
              child: Text(
                'Hello, Flutter!',
                style: TextStyle(
                  fontSize: 24,
                  color: _textColor,
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: navigateToSecondScreen,
              child: Text('Go to Second Animation'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: toggleVisibility,
        child: Icon(Icons.play_arrow),
      ),
    );
  }
}
