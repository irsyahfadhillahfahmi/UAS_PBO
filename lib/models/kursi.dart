import 'mebel.dart';

class Kursi extends Mebel {
  int kapasitasDuduk; // Contoh: 1 untuk kursi biasa, 3 untuk sofa panjang

  // Inheritance (pewarisan) dari class Mebel
  Kursi(String nama, double harga, this.kapasitasDuduk) : super(nama, harga);

  // Polymorphism: menimpa method tampilkanInfo dari class induk
  @override
  void tampilkanInfo() {
    print('🛋️ [KURSI] : $nama | Harga: Rp$harga | Kapasitas: $kapasitasDuduk Orang');
  }
}