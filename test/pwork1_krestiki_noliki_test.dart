import 'dart:math';

import 'package:pwork1_krestiki_noliki/pwork1_krestiki_noliki.dart';
import 'package:test/test.dart';
import 'dart:convert';
import 'dart:io';

void main() {
  start();
}

void start() {
  print("Начать крестики-нолики? \n1)да 2)нет");
  String? answer = stdin.readLineSync(encoding: utf8);
  if (answer == "1") {
    print("Играть с 1)ботом 2)другим игроком на 1 устройстве");
    answer = stdin.readLineSync(encoding: utf8);
    if (answer == "1") {
      game_wih_bot();
    } else if (answer == "2") {
      game_with_human();
    }
  } else if (answer == "2") {
    exit(0);
  }
}

String one = "";
String two = "";
void game_with_human() {
  var rand = Random().nextInt(2);
  if (rand == 0) {
    one = "O";
    two = "X";
  } else if (rand == 1) {
    one = "O";
    two = "X";
  }

  while (true) {
    List<List<String>> matrix = [
      [">", "1", "2", "3"],
      ["1", "-", "-", "-"],
      ["2", "-", "-", "-"],
      ["3", "-", "-", "-"],
    ];
    print("Ходят $one");
    matrix.forEach((row) {
      print(row);
    });
    print("Введите столбец");
    String? answer = stdin.readLineSync(encoding: utf8);
    int x1 = int.parse(answer!);
    print("Введите столбец");
    answer = stdin.readLineSync(encoding: utf8);
    int x2 = int.parse(answer!);
    matrix[x1][x2] = one;
    check(matrix);

    print("Ходят $two");
    matrix.forEach((row) {
      print(row);
    });
    print("Введите столбец");
    answer = stdin.readLineSync(encoding: utf8);
    x1 = int.parse(answer!);
    print("Введите столбец");
    answer = stdin.readLineSync(encoding: utf8);
    x2 = int.parse(answer!);
    matrix[x1][x2] = two;
    check(matrix);
  }
}

void game_wih_bot() {}

void check(List<List<String>> number) {
  if (number[0][0] == number[0][1] &&
      number[0][0] == number[0][2] &&
      number[0][1] != "-") {
    win(number[0][1]);
  }
  if (number[1][0] == number[1][1] &&
      number[1][0] == number[1][2] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }
  if (number[2][0] == number[2][1] &&
      number[2][0] == number[2][2] &&
      number[2][1] != "-") {
    win(number[2][1]);
  }

  if (number[0][0] == number[1][0] &&
      number[0][0] == number[2][0] &&
      number[0][0] != "-") {
    win(number[0][0]);
  }
  if (number[0][1] == number[1][1] &&
      number[0][1] == number[2][1] &&
      number[0][1] != "-") {
    win(number[0][1]);
  }
  if (number[0][2] == number[1][2] &&
      number[0][2] == number[2][2] &&
      number[0][2] != "-") {
    win(number[0][2]);
  }

  if (number[0][0] == number[1][1] &&
      number[0][0] == number[2][2] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }
  if (number[0][2] == number[1][1] &&
      number[2][0] == number[2][0] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }

  var q = 0;
  number.forEach((row) {
    row.forEach((cell) {
      if (cell == "-") {
        q = q + 1;
      }
    });
  });
  if (q == 0) {
    win("-");
  }
}

void win(String player) {
  if (player == "-") {
    print("Ничья");
  } else {
    print("Победил $player");
  }
  start();
}
