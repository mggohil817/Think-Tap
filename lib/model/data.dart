class Data{
  static String? s1,s2,s3,s4;
  static List<String> numbers = [
  '5', '6', '7', '8', '9', '10', '11', '12',
  '13', '14', '15','16', '17',
  '18', '19', '20'];

static List<Map<String, dynamic>> categoryMap = [
  {'name': 'General Knowledge', 'id': 9},
  {'name': 'Entertainment: Film', 'id': 11},
  {'name': 'Science & Nature', 'id': 17},
  {'name': 'Science: Computers', 'id': 18},
  {'name': 'Science: Mathematics', 'id': 19},
  {'name': 'Mythology', 'id': 20},
  {'name': 'Sports', 'id': 21},
  {'name': 'Geography', 'id': 22},
  {'name': 'History', 'id': 23},
  {'name': 'Animals', 'id': 27},
  {'name': 'Vehicles', 'id': 28},
  {'name': 'Science: Gadgets', 'id': 30},
];

static List<String> difficulties = [
  'Easy',
  'Medium',
  'Hard',
];
static List<Map<String,dynamic>> questionTypes = [
  {'type':'Any Type','str':'Any Type'},
  {'type':'Multiple Choice','str':'multiple'},
  {'type':'True / False','str':'boolean'}
];


static List<String> myq=[];
static List<String> answer=[];
static List<dynamic> wanswer=[];
static List<int?> selected=[];
static List<int> points=[];

}