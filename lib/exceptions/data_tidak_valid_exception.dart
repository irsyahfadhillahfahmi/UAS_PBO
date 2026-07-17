// Exception buatan sendiri untuk menangani error jika input data salah
class DataTidakValidException implements Exception {
  final String pesan;
  DataTidakValidException(this.pesan);

  @override
  String toString() => 'Error Validasi: $pesan';
}