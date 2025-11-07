void main() {

  Set<String> allfruits = {'Apple', 'Banana', 'Mango', 'Orange', 'Grapes'};

  print('List of fruits:');
  for (String fruit in allfruits) {
    print(fruit);
  }

  print('\nAll fruits:');
  allfruits.forEach((fruit) => print(fruit));
}
