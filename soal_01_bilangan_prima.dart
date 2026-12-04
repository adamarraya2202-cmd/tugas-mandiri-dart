bool isPrima(int angka) {
  if (angka < 2) return false;

  for (var pembagi = 2; pembagi * pembagi <= angka; pembagi++) {
    if (angka % pembagi == 0) return false;
  }
  return true;
}

void main() {
  const angka = 29;
  print('$angka adalah bilangan prima: ${isPrima(angka)}');
}
