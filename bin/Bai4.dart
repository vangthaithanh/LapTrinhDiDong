import 'dart:io';

void main() {
  // a) Nhap chuoi va in ra
  stdout.write('Nhap chuoi: ');
  String chuoi = stdin.readLineSync() ?? '';

  print('\n(a) Chuoi vua nhap: "$chuoi"');

  // b) Dem so ky tu la nguyen am (khong phan biet hoa/thuong)
  String chuoiThuong = chuoi.toLowerCase();
  int demNguyenAm = 0;

  for (int i = 0; i < chuoiThuong.length; i++) {
    String kyTu = chuoiThuong[i];
    if (kyTu == 'a' || kyTu == 'e' || kyTu == 'i' || kyTu == 'o' || kyTu == 'u') {
      demNguyenAm++;
    }
  }

  print('(b) So ky tu la nguyen am (a,e,i,o,u): $demNguyenAm');

  // c) Dem so tu trong chuoi
  String chuoiDaCatRia = chuoi.trim();
  int demTu = 0;

  if (chuoiDaCatRia.isEmpty) {
    demTu = 0;
  } else {
    List<String> danhSachTuTam = chuoiDaCatRia.split(' ');
    for (int i = 0; i < danhSachTuTam.length; i++) {
      if (danhSachTuTam[i].trim().isNotEmpty) {
        demTu++;
      }
    }
  }

  print('(c) So tu trong chuoi: $demTu');

  // d) Kiem tra doi xung (Palindrome)
  String chuoiChuanHoa = '';
  for (int i = 0; i < chuoiThuong.length; i++) {
    String kyTu = chuoiThuong[i];
    if (kyTu != ' ') {
      chuoiChuanHoa += kyTu; 
    }
  }

  bool laDoiXung = true;
  int trai = 0;
  int phai = chuoiChuanHoa.length - 1;

  while (trai < phai) {
    if (chuoiChuanHoa[trai] != chuoiChuanHoa[phai]) {
      laDoiXung = false;
      break;
    }
    trai++;
    phai--;
  }

  print('(d) Chuoi doi xung? ${laDoiXung ? "CO" : "KHONG"}');

  // e) Dao nguoc tu trong chuoi
  List<String> danhSachTu = [];
  if (chuoiDaCatRia.isNotEmpty) {
    List<String> danhSachTuTam = chuoiDaCatRia.split(' ');
    for (int i = 0; i < danhSachTuTam.length; i++) {
      String tu = danhSachTuTam[i].trim();
      if (tu.isNotEmpty) {
        danhSachTu.add(tu);
      }
    }
  }

  String chuoiDaoTu = '';
  for (int i = danhSachTu.length - 1; i >= 0; i--) {
    chuoiDaoTu += danhSachTu[i];
    if (i != 0) {
      chuoiDaoTu += ' ';
    }
  }

  print('(e) Dao nguoc tu trong chuoi: "$chuoiDaoTu"');
}
