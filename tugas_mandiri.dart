import 'dart:io';

bool isPrima(int angka) {
  if (angka < 2) return false;
  for (var pembagi = 2; pembagi * pembagi <= angka; pembagi++) {
    if (angka % pembagi == 0) return false;
  }
  return true;
}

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

bool isPalindrom(String teks) {
  var huruf = teks.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  return huruf == huruf.split('').reversed.join();
}

String fizzBuzz(int angka) {
  if (angka % 15 == 0) return 'FizzBuzz';
  if (angka % 3 == 0) return 'Fizz';
  if (angka % 5 == 0) return 'Buzz';
  return angka.toString();
}

List<int> deretFibonacci(int jumlah) {
  if (jumlah <= 0) return [];

  var hasil = <int>[0];
  if (jumlah == 1) return hasil;

  hasil.add(1);
  for (var i = 2; i < jumlah; i++) {
    hasil.add(hasil[i - 1] + hasil[i - 2]);
  }
  return hasil;
}

int jumlahElemen(List<int> angka) {
  var total = 0;
  for (final nilai in angka) {
    total += nilai;
  }
  return total;
}

List<int> nilaiTertinggiTerendah(List<int> angka) {
  if (angka.isEmpty) {
    throw ArgumentError('Daftar tidak boleh kosong');
  }

  var tertinggi = angka.first;
  var terendah = angka.first;
  for (final nilai in angka.skip(1)) {
    if (nilai > tertinggi) tertinggi = nilai;
    if (nilai < terendah) terendah = nilai;
  }
  return [tertinggi, terendah];
}

List<int> balikUrutan(List<int> angka) =>
    angka.reversed.toList(growable: false);

int hitungHurufVokal(String teks) {
  var jumlah = 0;
  for (final karakter in teks.toLowerCase().split('')) {
    if ('aiueo'.contains(karakter)) jumlah++;
  }
  return jumlah;
}

String nilaiGrade(int nilai) => switch (nilai) {
  >= 85 => 'A',
  >= 70 => 'B',
  >= 55 => 'C',
  _ => 'D',
};

void tampilkanJudul(int nomor, String judul) {
  print('\n$nomor. $judul');
}

void main() {
  print('TUGAS MANDIRI - 10 SOAL LOGIKA DART');

  tampilkanJudul(1, 'Bilangan Prima');
  print('Apakah 29 prima? ${isPrima(29)}');
  print('Apakah 30 prima? ${isPrima(30)}');

  tampilkanJudul(2, 'Faktorial');
  print('5! = ${faktorial(5)}');

  tampilkanJudul(3, 'Palindrom');
  print(
    'kata-katak adalah palindrom: ${isPalindrom('kata-katak'.replaceAll('-', ''))}',
  );
  print(
    '"Kasur ini rusak" adalah palindrom: ${isPalindrom('Kasur ini rusak')}',
  );

  tampilkanJudul(4, 'FizzBuzz');
  print(List.generate(15, (index) => fizzBuzz(index + 1)).join(', '));

  tampilkanJudul(5, 'Deret Fibonacci');
  print('10 suku pertama: ${deretFibonacci(10)}');

  tampilkanJudul(6, 'Jumlah Elemen List');
  print('Jumlah [10, 20, 30, 40]: ${jumlahElemen([10, 20, 30, 40])}');

  tampilkanJudul(7, 'Nilai Tertinggi dan Terendah');
  print(
    'Tertinggi dan terendah [7, 2, 9, 4, 6]: '
    '${nilaiTertinggiTerendah([7, 2, 9, 4, 6])}',
  );

  tampilkanJudul(8, 'Membalik Urutan');
  print('[1, 2, 3, 4, 5] dibalik: ${balikUrutan([1, 2, 3, 4, 5])}');

  tampilkanJudul(9, 'Menghitung Huruf Vokal');
  print(
    'Jumlah vokal pada "Pemrograman Web": '
    '${hitungHurufVokal('Pemrograman Web')}',
  );

  tampilkanJudul(10, 'Konversi Nilai ke Grade');
  print('Nilai 78 mendapat grade ${nilaiGrade(78)}');

  stdout.flush();
}
