int hitungHurufVokal(String teks) {
  var jumlah = 0;
  for (final karakter in teks.toLowerCase().split('')) {
    if ('aiueo'.contains(karakter)) jumlah++;
  }
  return jumlah;
}

void main() {
  const teks = 'Pemrograman Web';
  print('Jumlah huruf vokal pada "$teks": ${hitungHurufVokal(teks)}');
}
