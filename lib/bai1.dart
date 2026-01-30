import 'dart:io';

int calculate() {
  return 6 * 7;
}
void bai1()
{
  print("Nhập vào số que kem");
  int soQueKem = int.parse(stdin.readLineSync()!);
  print("Nhập giá tiền 1 que kem");
  int giaTienQueKem = int.parse(stdin.readLineSync()!);
  if (soQueKem < 0) {
    print("Số que kem không hợp lệ");
  }
  if(soQueKem >10)
  {
    print("Tổng tiền phải trả là (giảm 10%): ${soQueKem * giaTienQueKem * 0.9}");
  }
  else if(soQueKem >=5)
  {
    print("Tổng tiền phải trả là (giảm 5%): ${soQueKem * giaTienQueKem * 0.95}");
  }
  else
  {
    print("Tổng tiền phải trả là: ${soQueKem * giaTienQueKem}");
  }
}

int readPositiveIntGreaterThan10() {
  while (true) {
    stdout.write('Nhap so nguyen duong > 10: ');
    final s = stdin.readLineSync();
    final n = int.tryParse((s ?? '').trim());
    if (n != null && n > 10) return n;
    print('Gia tri khong hop le. Vui long nhap lai!');
  }
}

