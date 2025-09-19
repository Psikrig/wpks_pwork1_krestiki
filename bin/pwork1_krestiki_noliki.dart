import 'dart:math';

import 'dart:convert';
import 'dart:io';

void main() {
  start();
}

void start() {
  print("Начать крестики-нолики? \n1)да 2)нет");
  String? answer = stdin.readLineSync(encoding: utf8);
  while (true) {
    if (answer == "1") {
      print("Играть с 1)ботом 2)другим игроком на 1 устройстве");
      answer = stdin.readLineSync(encoding: utf8);
      if (answer == "1") {
        game_wih_bot();
        break;
      } else if (answer == "2") {
        game_with_human();
        break;
      }
    } else if (answer == "2") {
      print("elfxb!");
      exit(0);
    } else {
      print("Неподходящий  ввод");
    }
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
  List<List<String>> matrix = [
    [" ", "1", "2", "3"],
    ["1", "-", "-", "-"],
    ["2", "-", "-", "-"],
    ["3", "-", "-", "-"],
  ];
  while (true) {
    print("Ходят $one");
    matrix.forEach((row) {
      String row1 = "";
      row.forEach((action) {
        row1 = row1 + action;
      });
      print(row1);
    });

    while (true) {
      print("Введите строку");
      String? answer = stdin.readLineSync(encoding: utf8);
      int x1 = int.parse(answer!);
      print("Введите столбец");
      answer = stdin.readLineSync(encoding: utf8);
      int x2 = int.parse(answer!);
      if (x1 > 0 && x1 < 4 && x2 > 0 && x2 < 4) {
        if (matrix[x1][x2] == "-") {
          matrix[x1][x2] = one;

          break;
        } else {
          print("Занято!");
        }
      } else {
        print("Неподходящий  ввод");
      }
    }
    check(matrix);
    print("Ходят $two");
    matrix.forEach((row) {
      String row1 = "";
      row.forEach((action) {
        row1 = row1 + action;
      });
      print(row1);
    });

    while (true) {
      print("Введите столбец");
      String? answer = stdin.readLineSync(encoding: utf8);
      int x2 = int.parse(answer!);
      print("Введите строку");
      answer = stdin.readLineSync(encoding: utf8);
      int x1 = int.parse(answer!);
      if (x1 > 0 && x1 < 4 && x2 > 0 && x2 < 4) {
        if (matrix[x1][x2] == "-") {
          matrix[x1][x2] = two;

          break;
        } else {
          print("Занято!");
        }
      } else {
        print("Неподходящий  ввод");
      }
    }
    check(matrix);
  }
}

void game_wih_bot() {
  var rand = Random().nextInt(2);
  if (rand == 0) {
    one = "O";
    two = "X";
  } else if (rand == 1) {
    one = "O";
    two = "X";
  }
  List<List<String>> matrix = [
    [" ", "1", "2", "3"],
    ["1", "-", "-", "-"],
    ["2", "-", "-", "-"],
    ["3", "-", "-", "-"],
  ];
  while (true) {
    print("Ходят $one (вы)");
    matrix.forEach((row) {
      String row1 = "";
      row.forEach((action) {
        row1 = row1 + action;
      });
      print(row1);
    });

    while (true) {
      print("Введите строку");
      String? answer = stdin.readLineSync(encoding: utf8);
      int x1 = int.parse(answer!);
      print("Введите столбец");
      answer = stdin.readLineSync(encoding: utf8);
      int x2 = int.parse(answer!);
      if (x1 > 0 && x1 < 4 && x2 > 0 && x2 < 4) {
        if (matrix[x1][x2] == "-") {
          matrix[x1][x2] = one;

          break;
        } else {
          print("Занято!");
        }
      } else {
        print("Неподходящий  ввод");
      }
    }
    check(matrix);
    print("Ходят $two (бот)");
    matrix.forEach((row) {
      String row1 = "";
      row.forEach((action) {
        row1 = row1 + action;
      });
      print(row1);
    });

    while (true) {
      var c1 = Random().nextInt(3) + 1;
      var c2 = Random().nextInt(3) + 1;
      if (matrix[c1][c2] == "-") {
        matrix[c1][c2] = two;
        break;
      }
    }
    check(matrix);
  }
}

void check(List<List<String>> number) {
  if (number[1][1] == number[1][2] &&
      number[1][1] == number[1][3] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }
  if (number[2][1] == number[2][2] &&
      number[2][1] == number[2][3] &&
      number[2][1] != "-") {
    win(number[2][1]);
  }
  if (number[3][1] == number[3][2] &&
      number[3][1] == number[3][3] &&
      number[3][1] != "-") {
    win(number[3][1]);
  }

  if (number[1][1] == number[2][1] &&
      number[1][1] == number[3][1] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }
  if (number[1][2] == number[2][2] &&
      number[1][2] == number[3][2] &&
      number[1][2] != "-") {
    win(number[1][2]);
  }
  if (number[1][3] == number[2][3] &&
      number[1][3] == number[3][3] &&
      number[1][3] != "-") {
    win(number[1][3]);
  }

  if (number[1][1] == number[2][2] &&
      number[1][1] == number[3][3] &&
      number[1][1] != "-") {
    win(number[1][1]);
  }
  if (number[1][3] == number[2][2] &&
      number[1][3] == number[3][1] &&
      number[1][3] != "-") {
    win(number[1][3]);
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
