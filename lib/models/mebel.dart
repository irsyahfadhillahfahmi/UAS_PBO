import '../exceptions/data_tidak_valid_exception.dart';

abstract class Mebel {
  // Encapsulation: menggunakan private field dengan tanda underscore (_)
  String _nama = '';
  double _harga = 0;

  Mebel(String nama, double harga) {
    this.nama = nama; // Memanggil setter agar melalui pengecekan validasi
    this.harga = harga;
  }

  // Getter (untuk mengambil nilai)
  String get nama => _nama;
  double get harga => _harga;

  // Setter dengan Validasi (untuk mengubah nilai dengan aturan)
  set nama(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Nama mebel tidak boleh kosong!');
    }
    _nama = value;
  }

  set harga(double value) {
    if (value < 0) {
      throw DataTidakValidException('Harga mebel tidak boleh minus/negatif!');
    }
    _harga = value;
  }

  // Method wajib yang nantinya akan di-override oleh class anak (Polymorphism)
  void tampilkanInfo();
}