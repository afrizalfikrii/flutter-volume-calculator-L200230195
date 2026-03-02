# 🔷 Kalkulator Volume Bangun Ruang (Flutter)

Aplikasi kalkulator 3D modern berbasis *mobile* yang dibangun menggunakan *framework* **Flutter**. Aplikasi ini mengimplementasikan antarmuka pengguna (UI) bergaya **Glassmorphism** dengan perpaduan tema gelap dan *neon glow* yang futuristik.

Aplikasi ini dikembangkan untuk memenuhi tugas mata kuliah Pemrograman Mobile.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![UI](https://img.shields.io/badge/UI-Glassmorphism-blueviolet?style=for-the-badge)

---

## ✨ Fitur Utama

Aplikasi ini dapat menghitung volume dari tiga jenis bangun ruang berikut secara *real-time*:

1. **📦 Kubus** — $V = s^3$
2. **🛢️ Tabung** — $V = \pi \times r^2 \times t$
3. **⛺ Kerucut** — $V = \frac{1}{3} \times \pi \times r^2 \times t$

Selain perhitungan matematis menggunakan `dart:math`, aplikasi ini juga menampilkan:

- **Navigasi Multi-Halaman:** Menggunakan sistem *routing* bawaan Flutter.
- **State Management:** Menggunakan `StatefulWidget` untuk memperbarui hasil secara dinamis.
- **Animasi UI:** Transisi hasil perhitungan (*Scale & Fade*) menggunakan `AnimatedSwitcher`.

---

##  Cara Menjalankan Aplikasi

Jika ingin mencoba menjalankan aplikasi ini di komputer lokal, ikuti langkah-langkah berikut:

1. Pastikan [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang di komputermu.

2. *Clone* repositori ini:
   ```bash
   git clone git@github.com:afrizalfikrii/flutter-volume-calculator-L200230195.git
   ```

3. Masuk ke direktori proyek:
   ```bash
   cd flutter-volume-calculator-L200230195
   ```

4. Unduh semua *dependencies*:
   ```bash
   flutter pub get
   ```

5. Jalankan aplikasi di emulator atau perangkat fisik:
   ```bash
   flutter run
   ```

---

## 👨‍💻 Informasi Pengembang

| Info | Detail |
| --- | --- |
| **Nama** | Afrizal Fikri |
| **NIM** | L200230195 |
| **Program Studi** | Teknik Informatika |
| **Universitas** | Universitas Muhammadiyah Surakarta |
| **Tahun Akademik** | 2025/2026 |