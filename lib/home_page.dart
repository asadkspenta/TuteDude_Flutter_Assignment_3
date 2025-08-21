import 'dart:math';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var backgroundColor = Colors.white;

  int emojiCounter = 0;
  String currentEmoji = '😐';

  int shapeCounter = 0;
  var currentShape = BoxShape.rectangle;
  var borderRadius;

  double fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  backgroundColor = Color(
                    Random().nextInt(0xFFFFFF),
                  ).withOpacity(1);
                });
              },
              child: Text("Chnage Background"),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(currentEmoji, style: const TextStyle(fontSize: 30)),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      emojiCounter++;
                      if (emojiCounter == 1) {
                        currentEmoji = '🙂';
                      } else if (emojiCounter == 2) {
                        currentEmoji = '😄';
                      } else if (emojiCounter == 3) {
                        currentEmoji = '🤩';
                      } else {
                        currentEmoji = '😐';
                        emojiCounter = 0;
                      }
                    });
                  },
                  child: Text("Chnage Emoji"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: currentShape,
                    borderRadius: borderRadius,
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      shapeCounter++;
                      if (shapeCounter == 1) {
                        currentShape = BoxShape.rectangle;
                        borderRadius = BorderRadius.circular(12);
                      } else if (shapeCounter == 2) {
                        currentShape = BoxShape.circle;
                        borderRadius = null;
                      } else {
                        currentShape = BoxShape.rectangle;
                        borderRadius = null;
                        shapeCounter = 0;
                      }
                    });
                  },
                  child: Text("Chnage Shape"),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Font Size", style: TextStyle(fontSize: fontSize)),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      fontSize += 2;
                      if (fontSize > 30) {
                        fontSize = 16;
                      }
                    });
                  },
                  child: const Text("Chnage Font Size"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
