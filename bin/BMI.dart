import 'dart:io';

void main() {
  print('=== Kalkulator BMI ===');
  stdout.write('Masukkan berat (kg): ');
  double berat = double.parse(stdin.readLineSync()!);

  stdout.write('Masukkan tinggi (cm): ');
  double tinggiCm = double.parse(stdin.readLineSync()!);

  if (berat <= 0 || tinggiCm <= 0) {
    print("Input tidak valid! Berat dan tinggi harus lebih dari 0.");
    return;
  }