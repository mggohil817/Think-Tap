import 'package:flutter/material.dart';
import 'package:quiz/model/data.dart';
import 'package:quiz/pages/quiz_boolean.dart';
import 'package:quiz/pages/quiz_page.dart';
import 'package:quiz/service/trivia_api.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<StatefulWidget> createState() => MyHomeState();
}

class MyHomeState extends State<MyHomePage> {
  final TriviaApi api = TriviaApi();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      right: false,
      left: false,
      child: Scaffold(
        backgroundColor: Color(0xFFD9C9E5),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: 300,
              margin: EdgeInsets.only(top: 120, bottom: 50),

              child: Center(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Think',
                          style: TextStyle(
                            color: Color(
                              0xFF4B2E6F,
                            ), // This will be replaced by shader
                            fontSize: 55,
                            fontFamily: 'Fredoka',
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1.3,
                          ),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Tap',
                          style: TextStyle(
                            color: Color(0xFF4B2E6F),
                            fontSize: 55,
                            fontFamily: 'Fredoka',
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Every Tap Counts!',
                      style: TextStyle(fontFamily: 'WinkyRough', fontSize: 17),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              height: 45,
              margin: EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 40),
              decoration: BoxDecoration(
                color: Color(0xFFE6CCFF),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(width: 1.5, color: Colors.black),
              ),
              child: Center(
                child: Text(
                  'Make your selections to begin!',
                  style: TextStyle(
                    fontFamily: 'WinkyRough',
                    fontSize: 17,
                    color: Color(0xFF4B2E6F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10, right: 10, bottom: 30),
                  height: 50,
                  width: 170,
                  decoration: BoxDecoration(
                    color: Color(0xFFB692F6),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.5, color: Colors.black),
                  ),
                  child: Center(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        menuMaxHeight: 250,
                        isDense: true, // Reduces vertical padding
                        iconSize: 20, // Smaller dropdown icon
                        style: const TextStyle(fontSize: 13),
                        value: Data.s1,
                        hint: Text(
                          'Number of Questions',
                          style: TextStyle(
                            fontFamily: 'WinkyRough',
                            fontSize: 15,
                            color: Color(0xFF4B2E6F),
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        items: Data.numbers.map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(
                              category,
                              style: TextStyle(
                                fontFamily: 'WinkyRough',
                                fontSize: 17,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            Data.s1 = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(left: 10, right: 10, bottom: 30),
                  height: 50,
                  width: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFA3D9C6),
                    border: Border.all(width: 1.5, color: Colors.black),
                  ),
                  child: Center(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        menuMaxHeight: 250,
                        isDense: true, // Reduces vertical padding
                        iconSize: 20, // Smaller dropdown icon
                        style: const TextStyle(fontSize: 13),
                        value: Data.s2,
                        hint: Text(
                          'Select Category',
                          style: TextStyle(
                            fontFamily: 'WinkyRough',
                            fontSize: 15,
                            color: Color(0xFF4B2E6F),
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        items: Data.categoryMap.map((
                          Map<String, dynamic> category,
                        ) {
                          return DropdownMenuItem<String>(
                            value: category['id'].toString(),
                            child: Text(
                              category['name'],
                              style: TextStyle(
                                fontFamily: 'WinkyRough',
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            Data.s2 = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(10),
                  height: 50,
                  width: 170,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFA3D9C6),
                    border: Border.all(width: 1.5, color: Colors.black),
                  ),
                  child: Center(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        isDense: true, // Reduces vertical padding
                        iconSize: 20, // Smaller dropdown icon
                        style: const TextStyle(fontSize: 13),
                        value: Data.s3,
                        hint: Text(
                          'Select Difficuly',
                          style: TextStyle(
                            fontFamily: 'WinkyRough',
                            fontSize: 15,
                            color: Color(0xFF4B2E6F),
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        items: Data.difficulties.map((String category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(
                              category,
                              style: TextStyle(
                                fontFamily: 'WinkyRough',
                                fontSize: 17,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            Data.s3 = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),

                Container(
                  height: 50,
                  width: 170,
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFB692F6),
                    border: Border.all(width: 1.5, color: Colors.black),
                  ),
                  child: Center(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        hint: Text(
                          'Select Q Type',
                          style: TextStyle(
                            fontFamily: 'WinkyRough',
                            fontSize: 15,
                            color: Color(0xFF4B2E6F),
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        isDense: true,
                        iconSize: 20,
                        value: Data.s4,
                        style: const TextStyle(fontSize: 13),
                        items: Data.questionTypes.map((
                          Map<String, dynamic> category,
                        ) {
                          return DropdownMenuItem(
                            value: category['str'].toString(),
                            child: Text(
                              category['type'],
                              style: TextStyle(
                                fontFamily: 'WinkyRough',
                                fontSize: 17,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            Data.s4 = value;
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),

            GestureDetector(
              onTap: () async {
                final s1 = Data.s1;
                final s2 = Data.s2;
                final s3 = Data.s3?.toLowerCase();
                final s4 = Data.s4;

                if (s1 != null && s2 != null && s3 != null && s4 != null) {
                  if (s2 != 'Any Type') {
                    try {
                      await api.getData(
                        'https://opentdb.com/api.php?amount=$s1&category=$s2&difficulty=$s3&type=$s4',
                      );

                      if (Data.myq.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'No questions found. Try different options.',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Colors.black,
                          ),
                        );
                        setState(() {
                          Data.s1 = null;
                          Data.s2 = null;
                          Data.s3 = null;
                          Data.s4 = null;
                        });
                        return;
                      }

                      if (s4 == 'multiple') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => QuizPage()),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuizBoolean(),
                          ),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Something went wrong: Try again with different options',
                            style: TextStyle(color: Colors.white),
                          ),
                          backgroundColor: Colors.black,
                        ),
                      );

                      setState(() {
                        Data.s1 = null;
                        Data.s2 = null;
                        Data.s3 = null;
                        Data.s4 = null;
                      });
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Any type is not available right now'),
                        backgroundColor: Colors.black,
                      ),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Please select the options to continue!'),
                      backgroundColor: Colors.black,
                    ),
                  );
                }
              },
              child: Container(
                margin: EdgeInsets.only(top: 45),
                child: Material(
                  elevation: 1,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 50,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Color(0xFF4B2E6F),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1.5, color: Colors.white),
                    ),
                    child: Center(
                      child: Text(
                        "Start Quiz",
                        style: TextStyle(
                          fontFamily: 'WinkyRough',
                          fontSize: 17,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
