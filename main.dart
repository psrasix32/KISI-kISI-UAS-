import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

List<Produk> katalog = [];
int nomor = 1;

void main() {
  bool berjalan = true;

  while (berjalan) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync()?.trim();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid. Silakan pilih 1, 2, atau 3.');
    }
    print('');
  }
}

void tampilmenu() {
  print('--Supermarket Apa Adanya--');
  print('(1) Tambah Produk');
  print('(2) Lihat Produk');
  print('(3) Hapus Produk');
}

void tambahproduk() {
  print('\n--- Pilih Jenis Produk ---');
  print('(1) Produk Susu Steril');
  print('(2) Produk Susu UHT');
  stdout.write('Masukkan pilihan jenis produk (1/2): ');
  String? jenis = stdin.readLineSync()?.trim();

  if (jenis == '1') {
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

    stdout.write('Kemasan (1. Kaca / 2. Kaleng): ');
    String? inputKemasan = stdin.readLineSync()?.trim();
    String kemasan;
    if (inputKemasan == '1') {
      kemasan = 'Kaca';
    } else if (inputKemasan == '2') {
      kemasan = 'Kaleng';
    } else {
      kemasan = '';
    }

    stdout.write('Apakah ada diskon (ya/tidak)? ');
    String? adaDiskon = stdin.readLineSync()?.trim().toLowerCase();

    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (angka bulat, tanpa %): ');
      persen = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;
    }

    Produksususteril produkSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    if (persen > 0) {
      double hasilDiskon = produkSteril.hargaDiskon(persen, harga);
      produkSteril.sethargadiskon(hasilDiskon);
    }

    katalog.add(produkSteril);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else if (jenis == '2') {
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

    stdout.write('Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    Produksusuuht produkUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(produkUht);
    nomor++;
    print('Produk berhasil ditambahkan');
  } else {
    print('Jenis produk tidak valid.');
  }
}

void lihatproduk() {
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  for (int i = 0; i < katalog.length; i++) {
    int noUrut = i + 1;
    Produk item = katalog[i];

    if (item is Produksususteril) {
      var hargaDiskonVal = item.gethargadiskon;
      String infoDiskon =
          (hargaDiskonVal > 0) ? '$hargaDiskonVal' : 'Tidak ada Diskon';

      print(
        'Susu Steril: $noUrut. id: ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getkemasan} | $infoDiskon',
      );
    } else if (item is Produksusuuht) {
      print(
        'Susu UHT: $noUrut. id: ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getrasa}',
      );
    }
  }
}

void hapusproduk() {
  lihatproduk();

  if (katalog.isEmpty) {
    return;
  }

  stdout.write('Masukkan ID produk yang ingin dihapus: ');
  int? idCari = int.tryParse(stdin.readLineSync()?.trim() ?? '');

  int indexDitemukan = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == idCari) {
      indexDitemukan = i;
      break;
    }
  }

  if (indexDitemukan == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  String namaProduk = katalog[indexDitemukan].getnama;
  stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
  String? konfirmasi = stdin.readLineSync()?.trim().toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(indexDitemukan);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}