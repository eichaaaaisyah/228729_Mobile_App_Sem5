import 'dart:math';

import 'package:flutter/material.dart';

// Step for stateful widget
// 1. Create a class that extends StatefulWidget & create a constructor
// 2. Create another class taht extends State<ClassName>
// 3. Create a createState() function in the class
// 4. Create a build() function in the state class
// 5.  Use setState for any UI updates

// This class is the static side of widget
class DiceRoller extends StatefulWidget {
  DiceRoller({super.key});

  // Create state helps to render the initial UI
  // It is only called when teh screen is first load
  // After this, all dynamic/changing screen handle by _DiceRollerState
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

// Underscore "_" means that the class is private
// State is the one that renders the UI "State"
// State is the dynamic part of the UI
class _DiceRollerState extends State<DiceRoller> {
  final randomizer = Random(); // Random class helps to generate random numbers
  var currentDiceNumber = 1;  // Default dice number

  void rollDice(){
    // setState will calll the build function everytime a variable inside it is updated
    // In this case, setState call the build function everytime "currentDiceNumber" changes
    // Note: calling build functuion = rerendering/reloading teh UI
    setState(() {
    // Since the number generator starts from 0-5, we add 1 to make it 1-6
    currentDiceNumber = randomizer.nextInt(6) + 1;
    print(currentDiceNumber);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Image of the die
        Image.asset('assets/dice-$currentDiceNumber.png', width: 200,),
        // Button that rools the dice
      TextButton(
        onPressed: rollDice, 
        child: const Text(
          "Press Me",
          style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }
}
