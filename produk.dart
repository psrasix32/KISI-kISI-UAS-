abstract class Produk {
  int _id;
  String _nama;
  double _berat;
  double _harga;

  Produk({
    required int id,
    required String nama,
    double berat = 0,
    required double harga,
  })  : _id = id,
        _nama = nama,
        _berat = berat,
        _harga = harga;

  int get getid => _id;
  String get getnama => _nama;
  double get getberat => _berat;
  double get getharga => _harga;

  set setid(int id) => _id = id;
  set setnama(String nama) => _nama = nama;
  set setberat(double berat) => _berat = berat;
  set setharga(double harga) => _harga = harga;
}