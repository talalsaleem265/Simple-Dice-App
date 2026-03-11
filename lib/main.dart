import 'package:flutter/material.dart';
import 'dart:math'; // used for random numbers

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Simple Dice App",
      theme: ThemeData(
        fontFamily: 'Poppins',
      ),
      home: const DiceHome(),
    );
  }
}

class DiceHome extends StatefulWidget {
  const DiceHome({super.key});

  @override
  State<DiceHome> createState() => _DiceHomeState();
}

class _DiceHomeState extends State<DiceHome> {

  // variable to store current dice number
  int diceNumber = 1;

  // function to roll dice
  void rollDice() {
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Dice App"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Tap the Dice to Roll",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Dice Image
            GestureDetector(
              onTap: rollDice,
              child: Image.asset(
                "assets/images/$diceNumber.png",
                width: 150,
              ),
            ),

            const SizedBox(height: 30),

            // Button to roll dice
            ElevatedButton(
              onPressed: rollDice,
              child: const Text(
                "Roll Dice",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}