import 'dart:io';

void main() {
  while (true) {
    print("\nAssignment Menu");
    print("1. Print 1 to 10");
    print("2. Print 10 to 1");
    print("3. Even numbers (1–50)");
    print("4. Odd numbers (1–50)");
    print("5. Sum from 1 to N");
    print("6. Multiplication Table");
    print("7. Count Digits");
    print("8. Reverse Number");
    print("9. Palindrome Check");
    print("10. Factorial");
    print("11. Star Pattern (Increasing)");
    print("12. Star Pattern (Decreasing)");
    print("13. Number Pattern");
    print("14. Largest in List");
    print("15. Count Even & Odd in List");
    print("16. Sum of Digits");
    print("17. Prime Check");
    print("18. Fibonacci Series");
    print("19. Input until 0");
    print("20. Guess the Number");
    print("21. Numbers divisible by 3");
    print("0. Exit");

    stdout.write("\nEnter choice: ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        print1to10();
        break;
      case 2:
        print10to1();
        break;
      case 3:
        evenNumbers();
        break;
      case 4:
        oddNumbers();
        break;
      case 5:
        sumToN();
        break;
      case 6:
        multiplicationTable();
        break;
      case 7:
        countDigits();
        break;
      case 8:
        reverseNumber();
        break;
      case 9:
        palindromeCheck();
        break;
      case 10:
        factorial();
        break;
      case 11:
        increasingStars();
        break;
      case 12:
        decreasingStars();
        break;
      case 13:
        numberPattern();
        break;
      case 14:
        largestInList();
        break;
      case 15:
        countEvenOddList();
        break;
      case 16:
        sumOfDigits();
        break;
      case 17:
        primeCheck();
        break;
      case 18:
        fibonacci();
        break;
      case 19:
        inputUntilZero();
        break;
      case 20:
        guessNumber();
        break;
      case 21:
        divisibleBy3();
        break;
      case 0:
        print("Exiting...");
        return;
      default:
        print("Invalid choice!");
    }
  }
}

// basic

void print1to10() {
  for (int i = 1; i <= 10; i++) {
    print(i);
  }
}

void print10to1() {
  int i = 10;
  while (i >= 1) {
    print(i);
    i--;
  }
}

void evenNumbers() {
  for (int i = 1; i <= 50; i++) {
    if (i % 2 == 0) print(i);
  }
}

void oddNumbers() {
  for (int i = 1; i <= 50; i++) {
    if (i % 2 != 0) print(i);
  }
}

void sumToN() {
  stdout.write("Enter N: ");
  int n = int.parse(stdin.readLineSync()!);

  int sum = 0;
  for (int i = 1; i <= n; i++) sum += i;

  print("Sum = $sum");
}

// intermediate

void multiplicationTable() {
  stdout.write("Enter number: ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= 10; i++) {
    print("$n x $i = ${n * i}");
  }
}

void countDigits() {
  stdout.write("Enter number: ");
  int num = int.parse(stdin.readLineSync()!);

  int count = 0;
  while (num > 0) {
    num ~/= 10;
    count++;
  }

  print("Digits = $count");
}

void reverseNumber() {
  stdout.write("Enter number: ");
  int num = int.parse(stdin.readLineSync()!);

  int rev = 0;
  while (num > 0) {
    rev = rev * 10 + (num % 10);
    num ~/= 10;
  }

  print("Reversed = $rev");
}

void palindromeCheck() {
  stdout.write("Enter number: ");
  int num = int.parse(stdin.readLineSync()!);

  int original = num;
  int rev = 0;

  while (num > 0) {
    rev = rev * 10 + (num % 10);
    num ~/= 10;
  }

  print(original == rev ? "Palindrome" : "Not Palindrome");
}

void factorial() {
  stdout.write("Enter number: ");
  int n = int.parse(stdin.readLineSync()!);

  int fact = 1;
  for (int i = 1; i <= n; i++) {
    fact *= i;
  }

  print("Factorial = $fact");
}

// patterns

void increasingStars() {
  for (int i = 1; i <= 5; i++) {
    print("*" * i);
  }
}

void decreasingStars() {
  for (int i = 5; i >= 1; i--) {
    print("*" * i);
  }
}

void numberPattern() {
  for (int i = 1; i <= 4; i++) {
    String row = "";
    for (int j = 1; j <= i; j++) {
      row += j.toString();
    }
    print(row);
  }
}

// logic

void largestInList() {
  List<int> arr = [10, 25, 5, 40, 15];
  int largest = arr[0];

  for (int num in arr) {
    if (num > largest) largest = num;
  }

  print("Largest = $largest");
}

void countEvenOddList() {
  List<int> arr = [1, 2, 3, 4, 5, 6];
  int even = 0, odd = 0;

  for (int num in arr) {
    if (num % 2 == 0)
      even++;
    else
      odd++;
  }

  print("Even = $even, Odd = $odd");
}

void sumOfDigits() {
  stdout.write("Enter number: ");
  int num = int.parse(stdin.readLineSync()!);

  int sum = 0;
  while (num > 0) {
    sum += num % 10;
    num ~/= 10;
  }

  print("Sum of digits = $sum");
}

void primeCheck() {
  stdout.write("Enter number: ");
  int num = int.parse(stdin.readLineSync()!);

  bool isPrime = true;

  if (num <= 1) {
    isPrime = false;
  } else {
    for (int i = 2; i < num; i++) {
      if (num % i == 0) {
        isPrime = false;
        break;
      }
    }
  }

  print(isPrime ? "Prime" : "Not Prime");
}

void fibonacci() {
  stdout.write("Enter terms: ");
  int n = int.parse(stdin.readLineSync()!);

  int a = 0, b = 1;

  for (int i = 0; i < n; i++) {
    print(a);
    int next = a + b;
    a = b;
    b = next;
  }
}

// while loop

void inputUntilZero() {
  int num;
  do {
    stdout.write("Enter number (0 to stop): ");
    num = int.parse(stdin.readLineSync()!);
  } while (num != 0);
}

void guessNumber() {
  int secret = 7;
  int guess = -1;

  while (guess != secret) {
    stdout.write("Guess: ");
    guess = int.parse(stdin.readLineSync()!);
  }

  print("Correct!");
}

void divisibleBy3() {
  int i = 1;

  while (i <= 100) {
    if (i % 3 == 0) print(i);
    i++;
  }
}
