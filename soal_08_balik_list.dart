List<int> balikUrutan(List<int> angka) =>
    angka.reversed.toList(growable: false);

void main() {
  const angka = [1, 2, 3, 4, 5];
  print('Urutan terbalik: ${balikUrutan(angka)}');
}
