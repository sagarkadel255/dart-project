void main() {
  List<int> numbers = [10, 20, 5, 8, 30, 25];
  int highest = numbers[0];
  int secondHighest = numbers[0];

  for (int num in numbers) {
    if (num > highest) {
      secondHighest = highest;
      highest = num;
    } else if (num > secondHighest && num != highest) {
      secondHighest = num;
    }
  }
  print('Second highest number is: $secondHighest');
}
