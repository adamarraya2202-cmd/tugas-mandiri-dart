String nilaiGrade(int nilai) => switch (nilai) {
  >= 85 => 'A',
  >= 70 => 'B',
  >= 55 => 'C',
  _ => 'D',
};

void main() {
  const nilai = 78;
  print('Nilai $nilai mendapat grade ${nilaiGrade(nilai)}');
}
