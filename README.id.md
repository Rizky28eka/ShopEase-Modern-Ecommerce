<div align="right">

[English](README.md) · **Bahasa Indonesia**

</div>

# ShopEase: aplikasi e-commerce dari sambutan sampai pembayaran

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)

ShopEase adalah antarmuka aplikasi belanja yang dibuat dari desain Figma. Isinya sambutan, daftar dan masuk, beranda produk, detail produk, keranjang dengan kupon, alamat pengiriman, ringkasan checkout, dan pilihan metode pembayaran.

**Bentuk produk:** aplikasi seluler Android dan iOS. Ini studi UI dengan produk contoh, bukan toko sungguhan.

## Daftar isi

- [Tangkapan layar](#tangkapan-layar)
- [Latar belakang](#latar-belakang)
- [Fitur](#fitur)
- [Arsitektur](#arsitektur)
- [Tech stack](#tech-stack)
- [Pengujian](#pengujian)
- [Status](#status)
- [Memulai](#memulai)
- [Penulis](#penulis)

## Tangkapan layar

|   |   |   |   |
|---|---|---|---|
| <img src="assets/screenshots/home_screen.png" alt="ShopEase 1" width="200" /> | <img src="assets/screenshots/detail_screen.png" alt="ShopEase 2" width="200" /> | <img src="assets/screenshots/cart_screen.png" alt="ShopEase 3" width="200" /> | <img src="assets/screenshots/checkout_screen.png" alt="ShopEase 4" width="200" /> |

Video demo: [Instagram](https://www.instagram.com/p/CzThPV3Svl1/)

## Latar belakang

Mengubah berkas Figma menjadi widget Flutter adalah pekerjaan harian developer mobile. Proyek ini mengikuti satu desain dengan teliti di delapan layar dan hanya memakai Google Fonts sebagai dependensi.

## Fitur

**Akun**
- Sambutan, daftar, dan masuk dengan Ingat saya.

**Belanja**
- Beranda dengan produk dan laci dasbor.
- Detail produk dengan jumlah dan Tambah ke keranjang.
- Keranjang dengan kode kupon, subtotal, ongkos kirim, dan total.

**Checkout**
- Alamat pengiriman dengan ganti alamat.
- Ringkasan pesanan dan pilihan metode pembayaran.

## Arsitektur

```mermaid
flowchart LR
    U["Pengguna"] --> S["Layar Flutter"]
    S --> W["Widget dan tema bersama"]
    S --> D["Data contoh di Dart<br/>tanpa back end"]
```

## Tech stack

| Lapisan | Teknologi |
| --- | --- |
| Bahasa dan framework | Flutter, Dart (SDK `^3.8.0`) |
| Antarmuka | Google Fonts |

## Pengujian

Belum ada tes proyek. Satu-satunya tes adalah tes counter bawaan `flutter create`, dan tidak sesuai dengan aplikasi ini.

## Status

Proyek slicing UI untuk latihan dan portofolio. Layar memakai data contoh statis: tidak ada back end, login sungguhan, atau pembayaran, dan kodenya belum siap produksi.

## Memulai

### Prasyarat

- Flutter 3.32 atau rilis 3.x yang lebih baru (Dart SDK `^3.8.0`)

### Menjalankan

```bash
git clone https://github.com/Rizky28eka/shopease.git
cd shopease
flutter pub get
flutter run
```

## Penulis

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
