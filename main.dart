import 'dart:io';
import 'dart:convert';

void main() async {
  print("=== SMART QUIZ APP ===\n");

  // Load JSON file
  final file = File('txt.dart');
  String content = await file.readAsString();
  List questions = jsonDecode(content);

  int score = 0;

  for (int i = 0; i < questions.length; i++) {
    var q = questions[i];

    print("\nQ${i + 1}: ${q['question']}");

    List options = q['options'];

    for (int j = 0; j < options.length; j++) {
      print("$j. ${options[j]}");
    }

    stdout.write("Your answer (0-3): ");
    int userAnswer = int.parse(stdin.readLineSync()!);

    if (userAnswer == q['answer']) {
      print("✔ Correct!");
      score++;
    } else {
      print("✖ Wrong!");
    }
  }

  print("\n====================");
  print("Final Score: $score / ${questions.length}");
  print("====================");

  // Save result
  final resultFile = File("result.txt");
  await resultFile.writeAsString(
    "Final Score: $score / ${questions.length}",
  );

  print("Result saved in result.txt");
}