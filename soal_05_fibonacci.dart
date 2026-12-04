List<int> deretFibonacci(int jumlah) {
  if (jumlah <= 0) return [];

  final hasil = <int>[0];
  if (jumlah == 1) return hasil;

  hasil.add(1);
  for (var i = 2; i < jumlah; i++) {
    hasil.add(hasil[i - 1] + hasil[i - 2]);
  }
  return hasil;
}

void main() {
  print('10 suku pertama: ${deretFibonacci(10)}');
}
