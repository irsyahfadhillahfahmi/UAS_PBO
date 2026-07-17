import '../models/mebel.dart';

class Manager {
  // Collection (List): Untuk menyimpan semua data mebel toko
  final List<Mebel> _daftarMebel = [];

  void tambahMebel(Mebel mebel) {
    _daftarMebel.add(mebel);
    print('✅ Berhasil menambahkan "${mebel.nama}" ke dalam katalog toko!');
  }

  void tampilkanSemua() {
    if (_daftarMebel.isEmpty) {
      print('⚠️ Katalog mebel masih kosong. Silakan tambah data terlebih dahulu.');
      return;
    }
    print('\n--- KATALOG STOK MEBEL ---');
    for (var mebel in _daftarMebel) {
      mebel.tampilkanInfo();
    }
  }

  void cariMebel(String keyword) {
    // Higher Order Function (.where) untuk mencari data berdasarkan nama
    var hasil = _daftarMebel.where(
      (m) => m.nama.toLowerCase().contains(keyword.toLowerCase()),
    );

    if (hasil.isEmpty) {
      print('⚠️ Mebel dengan kata kunci "$keyword" tidak ditemukan.');
    } else {
      print('\n--- HASIL PENCARIAN MEBEL ---');
      for (var mebel in hasil) {
        mebel.tampilkanInfo();
      }
    }
  }

  double hitungTotalAset() {
    // Higher Order Function (.fold) untuk menjumlahkan seluruh harga mebel
    return _daftarMebel.fold(0, (total, mebel) => total + mebel.harga);
  }

  // Async/Await: Simulasi proses backup atau penyimpanan data yang butuh waktu
  Future<void> simpanData() async {
    print('\n⏳ Sedang memproses dan menyimpan data katalog ke database...');
    await Future.delayed(Duration(seconds: 2)); // Jeda simulasi 2 detik
    print('✅ Data mebel berhasil disimpan secara permanen!');
  }
}