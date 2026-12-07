mixin Diskon {
  double _hargadiskon = 0;

  double hargaDiskon(int persen, double harga) {
    return harga - (harga * persen / 100);
  }

  double get gethargadiskon => _hargadiskon;

  void sethargadiskon(double harga) {
    _hargadiskon = harga;
  }
}