import "dart:io";

void main() {
  double note1 = getNumber("Enter midtern exam note : "); //* midterm exam
  double note2 = getNumber("Enter final exam note : "); //* final exam
  double average = (note1 * 0.4) + (note2 * 0.6); //* average
  Map<String, String> result = {"success": "", "message": ""};

  print("-------------------------");
  if (note2 < 41) {
    result["success"] = "Stayed";
    result["message"] = "You failed because your final grade was less than 41.";
  } else if (average < 31) {
    result["success"] = "Stayed";
    result["message"] = "You failed because your average was less than 31.";
  } else {
    result["success"] = "Passed";
    result["message"] = "You passed";
  }

  result.forEach((key, value) {
    print("$key : $value");
  });

  print("-------------------------");
}

double getNumber(String message) {
  stdout.write(message);
  double? num = double.tryParse(stdin.readLineSync() ?? "");
  if (num == null) {
    print("Invalid number. Try again.");
    print("Program closing...");
    exit(-1);
  }
  return num;
}
