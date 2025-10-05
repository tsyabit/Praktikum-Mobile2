import 'dart:io';

void main() {
  // Baca input string
  String? input = stdin.readLineSync();
  if (input == null || input.isEmpty) {
    print(-1);
    return;
  }

  // Hitung jumlah huruf H, E, I
  int countH = 0;
  int countE = 0;
  int countI = 0;

  for (var ch in input.split('')) {
    if (ch == 'H') {
      countH++;
    } else if (ch == 'E') {
      countE++;
    } else if (ch == 'I') {
      countI++;
    }
  }

  // Jika salah satu huruf tidak ada, tidak mungkin membentuk HEI
  if (countH == 0 || countE == 0 || countI == 0) {
    print(-1);
    return;
  }

  // Cari jumlah set HEI yang bisa dibuat
  int minSet = [countH, countE, countI].reduce((a, b) => a < b ? a : b);

  // Panjang string cantik = 3 * jumlah set
  int panjangCantik = minSet * 3;

  print(panjangCantik);
}
