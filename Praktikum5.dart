import 'dart:collection';

void main() {
  // Queue awal
  Queue<String> antrean = Queue<String>();
  antrean.addAll(['Budi', 'Ani', 'Citra']);

  print("Daftar antrean awal:");
  print(antrean);

  // Tambahan
  antrean.add("Dewi");
  antrean.addFirst("Eko");
  print("\nAntrian setelah penambahan data:");
  print(antrean);

  // Queue NIM
  Queue<int> nimQueue = Queue<int>();
  nimQueue.addAll([1, 2, 3, 4, 5]);

  print("\nIsi antrean NIM:");
  print(nimQueue);

  print("\nKeluarkan elemen satu per satu:");
  while (nimQueue.isNotEmpty) {
    print("Mengeluarkan: ${nimQueue.removeFirst()}");
    print("Sisa antrean: $nimQueue");
  }
}
