// lib/string_calculator.dart
class StringCalculator {
  int _calledCount = 0;

  int add(String numbers) {
    _calledCount++;

    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = ',';
    String numbersToProcess = numbers;

    // Handle custom delimiter
    if (numbers.startsWith('//')) {
      int delimiterEndIndex = numbers.indexOf('\n');
      String delimiterPart = numbers.substring(2, delimiterEndIndex);
      delimiter = delimiterPart;
      numbersToProcess = numbers.substring(delimiterEndIndex + 1);
    }

    // Replace newlines with the delimiter
    numbersToProcess = numbersToProcess.replaceAll('\n', delimiter);

    // Split by delimiter and parse
    List<String> numberStrings = numbersToProcess.split(delimiter);
    List<int> parsedNumbers = [];
    List<int> negatives = [];

    for (String numStr in numberStrings) {
      if (numStr.isNotEmpty) {
        int num = int.parse(numStr);

        // Check for negatives
        if (num < 0) {
          negatives.add(num);
        }

        // Ignore numbers bigger than 1000
        if (num <= 1000) {
          parsedNumbers.add(num);
        }
      }
    }

    // Throw exception if negatives found
    if (negatives.isNotEmpty) {
      throw ArgumentError('negatives not allowed: ${negatives.join(', ')}');
    }

    // Sum all numbers
    return parsedNumbers.fold(0, (sum, num) => sum + num);
  }

  int getCalledCount() {
    return _calledCount;
  }
}