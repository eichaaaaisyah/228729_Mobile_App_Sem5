import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{
  StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Starting page image
          Image.asset(
            'assets/images/quiz-logo.png',  
            width: 300,
            ),
          
          const SizedBox(height: 50),
          
          // Quiz Title
          const Text(
            "Flutter Quiz App",
            style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            
            const SizedBox(height: 20),

            // Button to start the quiz
            OutlinedButton.icon(
              onPressed: () {
                startQuiz();
              }, 
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(width: 2, color: Colors.white),
              ),
              icon: const Icon(Icons.arrow_right_alt),
              label: const Text("Start Quiz"),
              iconAlignment: IconAlignment.end,
            ),
          ],
        ),
      );
  }
}
