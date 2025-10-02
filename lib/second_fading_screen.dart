import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class SecondFadingScreen extends StatefulWidget {
  @override
  _SecondFadingScreenState createState() => _SecondFadingScreenState();
}

class _SecondFadingScreenState extends State<SecondFadingScreen> {
  bool _isVisible = true;
  Color _textColor = Colors.deepPurple;

  void toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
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
              onPressed: () => Navigator.of(context).pop(),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Fading Animation'),
        actions: [
          IconButton(
            icon: Icon(Icons.color_lens),
            onPressed: _openColorPicker,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: Duration(seconds: 3),
              child: Text(
                'Slower Fade!',
                style: TextStyle(
                  fontSize: 28,
                  color: _textColor,
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: toggleVisibility,
              child: Text('Toggle Fade'),
            ),
          ],
        ),
      ),
    );
  }
}
