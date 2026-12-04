bool isPalindrom(String teks) {
  final huruf = teks.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  return huruf == huruf.split('').reversed.join();
}

void main() {
  const teks = 'Kasur ini rusak';
  print('"$teks" adalah palindrom: ${isPalindrom(teks)}');
}
