import 'dart:convert';

import 'package:html_unescape/html_unescape.dart';
import 'package:http/http.dart' as http;
import 'package:quiz/model/data.dart';
class TriviaApi {

  Future<void> getData(String url)async{

    
    final response = await http.get(Uri.parse(url),);
    final unescape = HtmlUnescape();


    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      
      final results = data['results'] as List;

      //to fetch all questions
      List<String> questions= results.map((item)=>unescape.convert(item['question'])).toList();
      
      Data.myq=questions;

      //to fetch all awswers
      List<String> answer= results.map((item)=>unescape.convert(item['correct_answer'])).toList();
      Data.answer=answer;

      //to fetch all wrong answer
      List<dynamic> worng= results.map((item)=>item['incorrect_answers']  as List).toList();
      Data.wanswer=worng;

      Data.selected=List<int?>.filled(Data.myq.length, null);
      Data.points=List<int>.filled(Data.myq.length,0);
      generateOptions();
    }else{
      print('error');
    }
  }


  void generateOptions(){

    for(int i=0;i<(Data.answer.length);i++){
      Data.wanswer[i].add(Data.answer[i]);
      Data.wanswer[i].shuffle();
    }
    
  }
}