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
    double tinggiM = tinggiCm / 100;

  double bmi = berat / (tinggiM * tinggiM);

  print('\nBerat: ${berat.toStringAsFixed(1)} kg');
  print('Tinggi: ${tinggiCm.toStringAsFixed(1)} cm'); // tetap cm
  print('BMI: ${bmi.toStringAsFixed(2)}');

  // Kategorisasi BMI sesuai standar WHO
  String kategori;
  if (bmi < 18.5) {
    kategori = 'Kurus';
  } else if (bmi < 25) {
    kategori = 'Normal';
  } else if (bmi < 30) {
    kategori = 'Kelebihan berat badan (Overweight)';
  } else {
    kategori = 'Obesitas';
  }

  print('Kategori: $kategori');