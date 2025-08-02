import 'package:flutter/material.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:quiz/model/data.dart';
import 'package:quiz/pages/myhomepage.dart';
import 'package:quiz/pages/score.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<StatefulWidget> createState() => QuizState();
}

class QuizState extends State<QuizPage> {
  int flag = 0;
  int points = 0;
  int? selectedIndex;
  String submit = 'Next >';
  final unescape = HtmlUnescape();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: Scaffold(
        backgroundColor: Color(0xFFD9C9E5),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 45),
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MyHomePage()),
                );
              },
              icon: Container(
                margin: EdgeInsets.only(right: 40),
                alignment: Alignment.topRight,
                child: Icon(Icons.exit_to_app, size: 30, color: Colors.black),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 25, left: 25, right: 25, top: 5),
              child: Material(
                elevation: 3,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: MediaQuery.of(context).size.height / 1.55,
                  width: 350,

                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black, width: 2),
                    color: Color(0xFF4B2E6F),
                  ),
                  child: Column(
                    children: [
                      Text(
                        Data.myq[flag],
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontFamily: 'WinkyRough',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 0;
                            Data.selected[flag] = 0;
                            if (Data.wanswer[flag][0] == Data.answer[flag]) {
                              Data.points[flag] = 1;
                              points = Data.points.reduce((a, b) => a + b);
                            } else {
                              Data.points[flag] = 0;
                              points = Data.points.reduce((a, b) => a + b);
                            }
                            print(points);
                          });
                        },
                        child: Container(
                          height: 55,
                          width: 300,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color:
                                (selectedIndex == 0 || Data.selected[flag] == 0)
                                ? Color(0xFF00C853)
                                : Colors.white,
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                          child: Center(
                            child: Text(
                              unescape.convert(Data.wanswer[flag][0]),
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontFamily: 'WinkyRough',
                              ),
                            ),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 1;
                            Data.selected[flag] = 1;
                            if (Data.wanswer[flag][1] == Data.answer[flag]) {
                              Data.points[flag] = 1;
                              points = Data.points.reduce((a, b) => a + b);
                            } else {
                              Data.points[flag] = 0;
                              points = Data.points.reduce((a, b) => a + b);
                            }
                            print(points);
                          });
                        },
                        child: Container(
                          height: 55,
                          width: 300,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color:
                                (selectedIndex == 1 || Data.selected[flag] == 1)
                                ? Color(0xFF00C853)
                                : Colors.white,
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                          child: Center(
                            child: Text(
                              unescape.convert(Data.wanswer[flag][1]),
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontFamily: 'WinkyRough',
                              ),
                            ),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 2;
                            Data.selected[flag] = 2;
                            if (Data.wanswer[flag][2] == Data.answer[flag]) {
                              Data.points[flag] = 1;
                              points = Data.points.reduce((a, b) => a + b);
                            } else {
                              Data.points[flag] = 0;
                              points = Data.points.reduce((a, b) => a + b);
                            }
                            print(points);
                          });
                        },
                        child: Container(
                          height: 55,
                          width: 300,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color:
                                (selectedIndex == 2 || Data.selected[flag] == 2)
                                ? Color(0xFF00C853)
                                : Colors.white,
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                          child: Center(
                            child: Text(
                              unescape.convert(Data.wanswer[flag][2]),
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontFamily: 'WinkyRough',
                              ),
                            ),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = 3;
                            Data.selected[flag] = 3;
                            if (Data.wanswer[flag][3] == Data.answer[flag]) {
                              Data.points[flag] = 1;
                              points = Data.points.reduce((a, b) => a + b);
                            } else {
                              Data.points[flag] = 0;
                              points = Data.points.reduce((a, b) => a + b);
                            }
                            print(points);
                          });
                        },
                        child: Container(
                          height: 55,
                          width: 300,
                          margin: EdgeInsets.only(top: 10, left: 10, right: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color:
                                (selectedIndex == 3 || Data.selected[flag] == 3)
                                ? Color(0xFF00C853)
                                : Colors.white,
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                          child: Center(
                            child: Text(
                              unescape.convert(Data.wanswer[flag][3]),
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black87,
                                fontFamily: 'WinkyRough',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    if (flag > 0) {
                      if (flag > 0 && flag < Data.myq.length - 1) {
                        setState(() {
                          selectedIndex = null;
                          flag--;
                        });
                      } else if (flag == Data.myq.length - 1) {
                        setState(() {
                          submit = 'Next >';
                          selectedIndex = null;
                          flag--;
                        });
                      }
                    } else {
                      print('lower limit');
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 30),
                    child: Material(
                      elevation: 3,
                      borderRadius: BorderRadius.circular(5),
                      child: Container(
                        height: 55,
                        width: 90,
                        decoration: BoxDecoration(
                          color: Color(0xFF28B78D),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(width: 1.5, color: Colors.black),
                        ),

                        child: Center(
                          child: Text(
                            '< Previous',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              fontFamily: 'WinkyRough',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    if (flag < Data.myq.length - 1) {
                      if (flag == Data.myq.length - 2) {
                        setState(() {
                          submit = 'Submit';
                          selectedIndex = null;
                          flag++;
                        });
                      } else {
                        setState(() {
                          selectedIndex = null;
                          flag++;
                        });
                      }
                    } else if (flag == Data.myq.length - 1) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(
                              'Are you sure you want to submit?',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontFamily: 'WinkyRough',
                              ),
                            ),
                            backgroundColor: Color(0xFF4B2E6F),
                            actions: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ScorePage(score: points),
                                    ),
                                  );
                                },
                                child: Text('Yes'),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.only(right: 30),
                    child: Material(
                      elevation: 3,
                      borderRadius: BorderRadius.circular(5),
                      child: Container(
                        height: 55,
                        width: 90,
                        decoration: BoxDecoration(
                          color: Color(0xFF28B78D),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(width: 1.5, color: Colors.black),
                        ),

                        child: Center(
                          child: Text(
                            submit,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              fontFamily: 'WinkyRough',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
