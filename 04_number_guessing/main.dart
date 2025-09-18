import 'dart:math';
import 'dart:io';

void main() {
  var rnd = Random();
  int number = rnd.nextInt(101);
  int? guess;
  int health = 4;
  while (health > 0) {
    stdout.write("Tahmininiz : ");
    guess = int.tryParse(stdin.readLineSync() ?? "");
    if (guess == null) {
      print("Invalid proccess");
      continue;
    }
    if (guess == number) {
      print("Oyunu kazandınız");
      exit(0);
    } else if (guess > number) {
      print("Tahmininizi biraz küçültün.");
    } else if (guess < number) {
      print("Tahmininizi biraz büyültün.");
    }
    health--;
    if (health != 0) print("$health canınız kaldı");
  }
  print("Kaybettiniz oyun bitti, Doğru sayı : $number");
}
