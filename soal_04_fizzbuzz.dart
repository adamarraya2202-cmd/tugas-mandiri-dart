String fizzBuzz(int angka) {
  if (angka % 15 == 0) return 'FizzBuzz';
  if (angka % 3 == 0) return 'Fizz';
  if (angka % 5 == 0) return 'Buzz';
  return angka.toString();
}

void main() {
  final hasil = List.generate(15, (index) => fizzBuzz(index + 1));
  print(hasil.join(', '));
}
