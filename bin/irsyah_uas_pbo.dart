import 'dart:io';
import '../lib/models/meja.dart';
import '../lib/models/kursi.dart';
import '../lib/controllers/manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

void main() async {
  final manager = Manager();
  
  // Menambahkan data contoh saat aplikasi pertama kali dijalankan
  manager.tambahMebel(Meja('Meja Makan Minimalis', 1500000, 'Kayu Jati'));
  manager.tambahMebel(Kursi('Sofa Ruang Tamu L-Shape', 3500000, 4));

  while (true) {
    print('\n=============================================');
    print('       SISTEM MANAJEMEN TOKO MEBEL           ');
    print('=============================================');
    print('1. Tambah Mebel Baru');
    print('2. Lihat Semua Mebel');
    print('3. Cari Mebel');
    print('4. Hitung Total Aset & Simpan Data');
    print('5. Keluar');
    print('=============================================');
    stdout.write('Pilih menu (1-5): ');
    String? pilihan = stdin.readLineSync();

    try {
      switch (pilihan) {
        case '1':
          print('\nPilih Kategori Mebel:');
          print('1. Meja');
          print('2. Kursi / Sofa');
          stdout.write('Masukkan pilihan (1/2): ');
          String? kategori = stdin.readLineSync();

          stdout.write('Nama Mebel   : ');
          String nama = stdin.readLineSync() ?? '';

          stdout.write('Harga (Rp)   : ');
          double harga = double.tryParse(stdin.readLineSync() ?? '0') ?? -1;

          if (kategori == '1') {
            stdout.write('Bahan Utama (misal: Kayu Jati/Kaca): ');
            String bahan = stdin.readLineSync() ?? '-';
            manager.tambahMebel(Meja(nama, harga, bahan));
          } else if (kategori == '2') {
            stdout.write('Kapasitas Duduk (berapa orang): ');
            int kapasitas = int.tryParse(stdin.readLineSync() ?? '0') ?? 1;
            manager.tambahMebel(Kursi(nama, harga, kapasitas));
          } else {
            print('❌ Kategori tidak valid!');
          }
          break;

        case '2':
          manager.tampilkanSemua();
          break;

        case '3':
          stdout.write('\nMasukkan nama mebel yang ingin dicari: ');
          String keyword = stdin.readLineSync() ?? '';
          manager.cariMebel(keyword);
          break;

        case '4':
          double total = manager.hitungTotalAset();
          print('\n💰 Total Nilai Aset Mebel di Toko: Rp${total.toStringAsFixed(0)}');
          await manager.simpanData(); // Memanggil method async
          break;

        case '5':
          print('\n👋 Terima kasih telah menggunakan aplikasi Toko Mebel. Sampai jumpa!');
          exit(0);

        default:
          print('⚠️ Pilihan tidak tersedia. Silakan ketik angka 1 sampai 5.');
      }
    } on DataTidakValidException catch (e) {
      // Menangkap error jika input melanggar aturan (misal harga minus atau nama kosong)
      print('\n❌ $e');
    } catch (e) {
      // Menangkap error tak terduga lainnya
      print('\n❌ Terjadi kesalahan sistem: $e');
    }
  }
}