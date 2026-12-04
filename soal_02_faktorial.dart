int faktorial(int angka) {
  if (angka < 0) {
    throw ArgumentError('Faktorial tidak boleh menerima bilangan negatif');
  }

  var hasil = 1;
  for (var i = 2; i <= angka; i++) {
    hasil *= i;
  }
  return hasil;
}

void main() {
  const angka = 5;
  print('$angka! = ${faktorial(angka)}');
}
