import 'mebel.dart';

class Meja extends Mebel {
  String bahan; // Contoh: Kayu Jati, Kaca, Mahoni

  // Inheritance (pewarisan) dari class Mebel menggunakan 'super'
  Meja(String nama, double harga, this.bahan) : super(nama, harga);

  // Polymorphism: menimpa method tampilkanInfo dari class induk
  @override
  void tampilkanInfo() {
    print('🪑 [MEJA]  : $nama | Harga: Rp$harga | Bahan: $bahan');
  }
}