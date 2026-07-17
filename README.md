# Proyek UAS: Sistem Manajemen Toko Mebel (CLI)

**Nama**: [IRSYAH FADHILLAH FAHMI]  
**NIM**: [251240001643]  
**Mata Kuliah**: Pemrograman Berorientasi Objek (Dart)  

## 📌 Tema Aplikasi
Sistem Manajemen Toko Mebel berbasis Command Line Interface (CLI) menggunakan bahasa pemrograman Dart. Aplikasi ini dirancang untuk mendata katalog produk mebel seperti Meja dan Kursi/Sofa, mencari item tertentu, serta menghitung total valuasi aset mebel di dalam toko.

## 🚀 Fitur Program (5 Pilihan Menu Utama)
1. **Tambah Mebel Baru**: Menambahkan data Meja atau Kursi baru dengan sistem validasi otomatis.
2. **Lihat Semua Mebel**: Menampilkan seluruh katalog stok mebel beserta detail spesifikasinya.
3. **Cari Mebel**: Mencari mebel tertentu berdasarkan kata kunci nama produk.
4. **Hitung Total Aset & Simpan Data**: Menghitung kalkulasi total harga seluruh barang di toko dan melakukan simulasi penyimpanan data secara asinkron.
5. **Keluar**: Mengakhiri dan menutup program.

## 🛠️ Konsep OOP yang Diterapkan
* **Class & Object**: Memiliki 3 Class (`Mebel`, `Meja`, dan `Kursi`).
* **Encapsulation**: Menggunakan *private field* (`_nama`, `_harga`) serta *getter* & *setter* dengan validasi (harga tidak boleh negatif, nama tidak boleh kosong).
* **Inheritance**: Class `Meja` dan `Kursi` mewarisi (*extends*) sifat dari class induk `Mebel`.
* **Polymorphism**: Menimpa (*overriding*) method `tampilkanInfo()` sehingga output teks berbeda untuk Meja dan Kursi.
* **Collection & HOF**: Menggunakan `List<Mebel>` serta Higher Order Function (`.where()` untuk fitur pencarian dan `.fold()` untuk menghitung total aset).
* **Exception Handling**: Menggunakan `try-catch` dan membuat kelas error sendiri yaitu `DataTidakValidException`.
* **Async/Await**: Simulasi delay proses backup data ke sistem menggunakan `Future.delayed`.

## 💻 Cara Menjalankan Program
1. Buka terminal atau command prompt di dalam folder proyek ini.
2. Pastikan Dart SDK sudah terinstal di komputer.
3. Ketik perintah berikut lalu tekan Enter:
   ```bash
   dart run bin/main.dart
