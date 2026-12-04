int jumlahElemen(List<int> angka) {
  var total = 0;
  for (final nilai in angka) {
    total += nilai;
  }
  return total;
}

void main() {
  const angka = [10, 20, 30, 40];
  print('Jumlah $angka = ${jumlahElemen(angka)}');
}
