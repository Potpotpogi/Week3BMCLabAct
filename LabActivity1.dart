import 'dart:io';

void main() {
  bool running = true;

  while (running) {
    print('\n===== MAIN MENU =====');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('3. Exit');
    stdout.write('Choose an option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        running = false;
        print('Thank you for using the program!');
        break;

      default:
        print('Invalid choice. Try again.');
    }
  }
}

void budgetTracker() {
  print('\n===== BUDGET TRACKER =====');

  stdout.write('Enter monthly allowance: ');
  double? allowance = double.tryParse(stdin.readLineSync() ?? '');

  if (allowance == null || allowance <= 0) {
    print('Invalid allowance.');
    return;
  }

  stdout.write('Food expense: ');
  double? food = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Transportation expense: ');
  double? transport = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('School materials expense: ');
  double? school = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Other expenses: ');
  double? others = double.tryParse(stdin.readLineSync() ?? '');

  if (food == null || transport == null || school == null || others == null || food < 0 || transport < 0 || school < 0 || others < 0) {
    print('Invalid expense entered.');
    return;
  }

  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;

  double percentFood = (food / allowance) * 100;
  double percentTransport = (transport / allowance) * 100;
  double percentSchool = (school / allowance) * 100;
  double percentOthers = (others / allowance) * 100;

  print('\n===== RESULT =====');
  print('Allowance: $allowance');
  print('Total Expenses: $totalExpenses');
  print('Remaining Budget: $remaining');

  print('\nExpense Percentage');
  print('Food: ${percentFood.toStringAsFixed(2)}%');
  print('Transportation: ${percentTransport.toStringAsFixed(2)}%');
  print('School Materials: ${percentSchool.toStringAsFixed(2)}%');
  print('Others: ${percentOthers.toStringAsFixed(2)}%');

  if (totalExpenses > allowance) {
    print('\nWarning: Your plan exceeds your allowance!');
  } else if (totalExpenses == allowance) {
    print('\nYou are spending exactly your allowance. No savings left.');
  } else if (totalExpenses < allowance &&
      remaining >= allowance * 0.20) {
    print('\nGreat! You are saving at least 20% of your allowance.');
  } else {
    print('\nYou are within budget, but your savings are less than 20%.');
  }
}

// ==========================
// GRADE CALCULATOR
// ==========================
void gradeCalculator() {
  print('\n===== GRADE CALCULATOR =====');

  stdout.write('Number of quizzes: ');
  int? numberOfQuizzes = int.tryParse(stdin.readLineSync() ?? '');

  if (numberOfQuizzes == null || numberOfQuizzes <= 0) {
    print('Invalid number of quizzes.');
    return;
  }

  double totalQuiz = 0;
  int validQuiz = 0;

  for (int i = 1; i <= numberOfQuizzes; i++) {
    stdout.write('Quiz $i score: ');
    double? score = double.tryParse(stdin.readLineSync() ?? '');

    if (score == null || score < 0 || score > 100) {
      print('Invalid quiz score.');
      return;
    }

    totalQuiz += score;
    validQuiz++; // using ++
  }

  double quizAverage = totalQuiz / numberOfQuizzes;

  stdout.write('Midterm score: ');
  double? midterm = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Final exam score: ');
  double? finalExam = double.tryParse(stdin.readLineSync() ?? '');

  if (midterm == null ||
      finalExam == null ||
      midterm < 0 ||
      midterm > 100 ||
      finalExam < 0 ||
      finalExam > 100) {
    print('Invalid score.');
    return;
  }

  double finalGrade =
      (quizAverage * 0.30) +
      (midterm * 0.30) +
      (finalExam * 0.40);

  print('\n===== RESULT =====');
  print('Quiz Average: ${quizAverage.toStringAsFixed(2)}');
  print('Final Grade: ${finalGrade.toStringAsFixed(2)}');

  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  } else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  } else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  } else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  } else {
    print('At risk, Aliah. Grade: F');
  }

  print('Valid quiz entries: $validQuiz');
}