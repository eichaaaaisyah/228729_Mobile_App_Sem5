import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/answer_button.dart';

class QuestionScreen extends StatefulWidget {
  QuestionScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return QuestionScreenState();
  }
}

class QuestionScreenState extends State<QuestionScreen> {
  
  @override
  Widget build(BuildContext context) {
    final currentQuestion = "Why is this question";

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        //shift + alt + F reformat
        children: [
          Text(
            currentQuestion,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          AnswerButton(
            answerText: "Poopie Face", 
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
