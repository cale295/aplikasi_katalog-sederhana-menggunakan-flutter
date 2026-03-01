---

# 🛒 Aplikasi Katalog Makanan (Flutter)

Aplikasi katalog makanan sederhana berbasis Flutter yang menerapkan konsep Clean Architecture dan state management menggunakan Provider.
User dapat melihat daftar produk, menambahkan ke keranjang, melihat total harga, dan menghapus seluruh isi keranjang.

---

## 🚀 Fitur

* Menampilkan daftar produk
* Menambahkan produk ke keranjang
* Melihat daftar item di keranjang
* Menghitung total harga otomatis
* Menghapus seluruh isi keranjang
* Routing terpusat menggunakan AppRouter
* Dependency Injection sederhana

---

## 🏗 Struktur Folder

```
lib/
│
├── core/
│   └── routes/
│       └── app_router.dart
│
├── injection.dart
│
├── features/
│   └── cart/
|       ├── data/
|       |   ├── repositories/
│       │       └── cart_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── product.dart
│       │   └── repositories/
│       │       └── cart_repository.dart
│       │
│       ├── presentation/
│       │   ├── pages/
│       │   │   ├── catalog_page.dart
│       │   │   └── cart_page.dart
│       │   ├── providers/
│       │   │   └── cart_provider.dart
│       │   └── widget/
│       │       └── add_button_widget.dart
│
└── main.dart
```

---

## 🔌 Dependency Injection

File `injection.dart` digunakan untuk mengatur dependency antar layer.

Di dalamnya:

* Repository dibuat
* Repository diberikan ke Provider
* Provider dipakai oleh UI

Tujuannya supaya:

* UI tidak membuat repository sendiri
* Struktur lebih rapi
* Mudah dikembangkan jika nanti ingin mengganti sumber data

---

## 🔄 Alur Aplikasi (Sederhana)

### 1. Aplikasi dijalankan

`main.dart` memanggil dependency dari `injection.dart`, lalu menjalankan `MyApp`.

---

### 2. User membuka halaman katalog

`CatalogPage` menampilkan daftar produk makanan.

Saat tombol **Tambah** ditekan:

* `CartProvider.addItem()` dipanggil
* Data disimpan ke repository
* `notifyListeners()` dijalankan
* State otomatis diperbarui

---

### 3. User membuka halaman keranjang

User menekan icon cart → pindah ke `CartPage`.

Di halaman ini:

* Data diambil dari `CartProvider`
* Semua item ditampilkan dalam bentuk list
* Total harga dihitung menggunakan `fold()`

---

### 4. User menghapus keranjang

Saat tombol hapus ditekan:

* `CartProvider.removeAll()` dipanggil
* Repository menghapus semua data
* `notifyListeners()` dijalankan
* UI otomatis refresh dan keranjang kosong

---

## 🧠 Konsep yang Dipelajari

* Pemisahan layer (Domain & Presentation)
* State management menggunakan Provider
* Routing terpusat
* Dependency Injection sederhana
* Perhitungan data menggunakan fungsi `fold()`

---

## ▶️ Cara Menjalankan

1. Clone repository
2. Masuk ke folder project
3. Jalankan:

```
flutter pub get
flutter run
```

Pastikan Flutter sudah terinstall dengan benar.

---

## 📌 Tujuan Project

Project ini dibuat untuk memahami:

* Struktur project Flutter yang rapi
* Konsep Clean Architecture sederhana
* Pengelolaan state menggunakan Provider
* Alur data dari UI → Provider → Repository

---