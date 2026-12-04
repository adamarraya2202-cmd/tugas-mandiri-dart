({int tertinggi, int terendah}) cariTertinggiTerendah(List<int> angka) {
  if (angka.isEmpty) {
    throw ArgumentError('Daftar tidak boleh kosong');
  }

  var tertinggi = angka.first;
  var terendah = angka.first;
  for (final nilai in angka.skip(1)) {
    if (nilai > tertinggi) tertinggi = nilai;
    if (nilai < terendah) terendah = nilai;
  }
  return (tertinggi: tertinggi, terendah: terendah);
}

void main() {
  const angka = [7, 2, 9, 4, 6];
  final hasil = cariTertinggiTerendah(angka);
  print('Nilai tertinggi: ${hasil.tertinggi}');
  print('Nilai terendah: ${hasil.terendah}');
}
