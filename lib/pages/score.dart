import 'package:flutter/material.dart';
import 'package:quiz/model/data.dart';
import 'package:quiz/pages/myhomepage.dart';

class ScorePage extends StatelessWidget {
  final int score;
  const ScorePage({super.key, required this.score});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Color(0xFFD9C9E5),
        body: Center(
          child: Container(
            height: 400,
            width: 300,
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF4B2E6F),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(width: 2, color: Colors.black),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'You Scored',
                  style: TextStyle(
                    fontFamily: 'WinkyRough',
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '$score/${Data.myq.length}',
                  style: TextStyle(
                    fontFamily: 'WinkyRough',
                    fontSize: 45,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 50),
                Text(
                  "All set! Let's go Home.",
                  style: TextStyle(
                    fontFamily: 'WinkyRough',
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                IconButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => MyHomePage()),
                    );
                  },
                  icon: Icon(Icons.home, color: Colors.white, size: 35),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
