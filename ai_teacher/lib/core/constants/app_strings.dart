class AppStrings {
  AppStrings._(this.isHindi);

  final bool isHindi;

  static AppStrings of(bool isHindi) => AppStrings._(isHindi);

  String get appName => isHindi ? 'एआई टीचर' : 'AI Teacher';
  String get tagline =>
      isHindi ? 'कक्षा 1 का अपना शिक्षक' : 'Your Class 1 personal teacher';
  String get student => isHindi ? 'विद्यार्थी' : 'Student';
  String get parent => isHindi ? 'अभिभावक' : 'Parent';
  String get admin => isHindi ? 'एडमिन' : 'Admin';
  String get login => isHindi ? 'लॉग इन' : 'Login';
  String get email => isHindi ? 'ईमेल' : 'Email';
  String get password => isHindi ? 'पासवर्ड' : 'Password';
  String get chooseRole => isHindi ? 'भूमिका चुनें' : 'Choose your role';
  String get demoHint => isHindi
      ? 'डेमो: student@demo.com / parent@demo.com / admin@demo.com\nपासवर्ड: demo1234'
      : 'Demo: student@demo.com / parent@demo.com / admin@demo.com\nPassword: demo1234';
  String get chapters => isHindi ? 'पाठ' : 'Chapters';
  String get listen => isHindi ? 'सुनो' : 'Listen';
  String get play => isHindi ? 'चलाओ' : 'Play';
  String get pause => isHindi ? 'रोको' : 'Pause';
  String get replay => isHindi ? 'फिर से' : 'Replay';
  String get startQuestions => isHindi ? 'प्रश्न शुरू करें' : 'Start questions';
  String get microphone => isHindi ? 'माइक' : 'Microphone';
  String get tapToSpeak => isHindi ? 'बोलने के लिए माइक दबाओ' : 'Tap mic to speak';
  String get listening => isHindi ? 'सुन रहा हूँ...' : 'Listening...';
  String get stop => isHindi ? 'बंद करो' : 'Stop';
  String get next => isHindi ? 'अगला' : 'Next';
  String get submit => isHindi ? 'जमा करें' : 'Submit';
  String get score => isHindi ? 'अंक' : 'Score';
  String get report => isHindi ? 'रिपोर्ट' : 'Report';
  String get correct => isHindi ? 'सही' : 'Correct';
  String get partial => isHindi ? 'आंशिक सही' : 'Partially correct';
  String get incorrect => isHindi ? 'गलत' : 'Incorrect';
  String get explanation => isHindi ? 'व्याख्या' : 'Explanation';
  String get progress => isHindi ? 'प्रगति' : 'Progress';
  String get dailyTime => isHindi ? 'आज का समय' : 'Daily learning time';
  String get weakChapters => isHindi ? 'कमज़ोर पाठ' : 'Weak chapters';
  String get trend => isHindi ? 'सुधार' : 'Improvement trend';
  String get students => isHindi ? 'विद्यार्थी' : 'Students';
  String get addChapter => isHindi ? 'पाठ जोड़ें' : 'Add chapter';
  String get addQuestion => isHindi ? 'प्रश्न जोड़ें' : 'Add question';
  String get logout => isHindi ? 'लॉग आउट' : 'Logout';
  String get hindi => 'हिन्दी';
  String get english => 'English';
  String get trueLabel => isHindi ? 'सही' : 'True';
  String get falseLabel => isHindi ? 'गलत' : 'False';
  String get yourAnswer => isHindi ? 'तुम्हारा उत्तर' : 'Your answer';
  String get expected => isHindi ? 'सही उत्तर' : 'Expected answer';
  String get questionsAttempted => isHindi ? 'किए गए प्रश्न' : 'Questions attempted';
  String get timeSpent => isHindi ? 'लगा समय' : 'Time spent';
  String get completedChapters => isHindi ? ' पूरे किए पाठ' : 'Completed chapters';
  String get childProgress => isHindi ? 'बच्चे की प्रगति' : "Child's progress";
  String get oral => isHindi ? 'मौखिक' : 'Oral';
  String get mcq => isHindi ? 'बहुविकल्पी' : 'MCQ';
  String get trueFalse => isHindi ? 'सही/गलत' : 'True/False';
  String get teacherSays => isHindi ? 'टीचर कहते हैं' : 'Teacher says';
  String get continueReading => isHindi ? 'पढ़ना जारी रखो' : 'Keep reading';
  String get greatJob => isHindi ? 'बहुत बढ़िया!' : 'Great job!';
  String get tryAgain => isHindi ? 'फिर कोशिश करो' : 'Try again';
  String get skip => isHindi ? 'छोड़ो' : 'Skip';
  String get home => isHindi ? 'होम' : 'Home';
  String get class1Evs => isHindi ? 'कक्षा 1 · ई.वी.एस.' : 'Class 1 · EVS';
  String get welcome => isHindi ? 'नमस्ते' : 'Hello';
  String get evaluating => isHindi ? 'जवाब जाँच रहा हूँ...' : 'Checking your answer...';
  String get noFirebase => isHindi
      ? 'डेमो मोड: Firebase कुंजी के बिना भी ऐप चलता है।'
      : 'Demo mode: the app runs without Firebase keys.';
}
