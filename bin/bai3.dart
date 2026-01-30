import 'dart:io';
import 'dart:math';

int readInt({String prompt = ''}) {
  while (true) {
    if (prompt.isNotEmpty) stdout.write(prompt);
    final s = stdin.readLineSync();
    final n = int.tryParse((s ?? '').trim());
    if (n != null) return n;
    print('Vui long nhap so nguyen hop le!');
  }
}

void main() {
  final rng = Random();

  // nhap so luong phan tu
  final n = readInt(prompt: 'Nhap so luong phan tu danh sach: ');
  if (n <= 0) {
    print('So luong phai > 0');
    return;
  }
  final list = List<int>.generate(n, (_) => 5 + rng.nextInt(96)); 
  print('\n(a) Danh sach: $list');

  // b) Trung binh cong cac so le
  final oddNums = list.where((x) => x.isOdd).toList();
  if (oddNums.isEmpty) {
    print('(b) Danh sach khong co so le.');
  } else {
    final oddSum = oddNums.reduce((a, b) => a + b);
    final oddAvg = oddSum / oddNums.length;
    print('(b) TBC cac so le = $oddAvg (tong=$oddSum, dem=${oddNums.length})');
  }

  // c) Danh sach doi xung?
  bool isPalindrome = true;
  for (int i = 0, j = list.length - 1; i < j; i++, j--) {
    if (list[i] != list[j]) {
      isPalindrome = false;
      break;
    }
  }
  print('(c) Danh sach doi xung? ${isPalindrome ? "CO" : "KHONG"}');

  // d) Danh sach da sap xep tang dan?
  bool isSortedAsc = true;
  for (int i = 1; i < list.length; i++) {
    if (list[i] < list[i - 1]) {
      isSortedAsc = false;
      break;
    }
  }
  print('(d) Danh sach tang dan? ${isSortedAsc ? "CO" : "KHONG"}');

  // e) Phan tu lon nhat
  int maxVal = list[0];
  for (final v in list) {
    if (v > maxVal) maxVal = v;
  }
  print('(e) Phan tu lon nhat = $maxVal');

  // f) So chan lon nhat
  int? maxEven;
  for (final v in list) {
    if (v.isEven) {
      if (maxEven == null || v > maxEven) maxEven = v;
    }
  }
  if (maxEven == null) {
    print('(f) Danh sach khong co so chan.');
  } else {
    print('(f) So chan lon nhat = $maxEven');
  }

  // g) Nhap gia tri, tim va xoa cac phan tu bang gia tri do
  final target = readInt(prompt: '\nNhap gia tri can tim va xoa: ');
  final exists = list.contains(target);
  if (!exists) {
    print('(g) Khong tim thay.');
  } else {
    final before = List<int>.from(list);
    list.removeWhere((x) => x == target);
    print('(g) Tim thay $target. Da xoa tat ca phan tu bang $target.');
    print('    Truoc: $before');
    print('    Sau  : $list');
  }
}
