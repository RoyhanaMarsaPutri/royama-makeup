# ROYAMA BEAUTY — Aplikasi Booking Makeup

**Nama:** (isi) • **NIM:** (isi) • **Kelas:** SI 5C • **Mata Kuliah:** Pemrograman Mobile (SIF65005)
**Model:** Layanan Jasa Harian (On-Demand) • **Objek:** ROYAMA BEAUTY Jambi (https://royamamakeupjambi.blogspot.com)
**Video:** (isi) • **APK:** (isi) • **Screenshot:** (isi)

## Cara menjalankan
1. `flutter create --org id.ac.uinjambi.si5c --project-name royama_beauty .`
   (jalankan di folder ini; package jadi `id.ac.uinjambi.si5c.royama_beauty`)
2. Buat project di Firebase Console, aktifkan **Authentication > Email/Password**.
3. `dart pub global activate flutterfire_cli` lalu `flutterfire configure` (membuat `lib/firebase_options.dart`).
4. Push folder ini ke GitHub (repo `royama_beauty`), lalu ganti `USERNAME` di `lib/services/api_service.dart`.
   Endpoint REST API = file `api/services.json` lewat raw.githubusercontent.com.
5. `flutter pub get`, `flutter analyze`, `flutter run`.

## Ikon & nama aplikasi
- Taruh logo di `assets/icon/logo.png`, jalankan `dart run flutter_launcher_icons`.
- Nama: ubah `android:label` di `android/app/src/main/AndroidManifest.xml` menjadi `Royama Beauty`.

## Build rilis
`flutter build apk --release` -> `build/app/outputs/flutter-apk/app-release.apk`

## Struktur
`lib/models` • `lib/services` (ApiService, DbService) • `lib/providers` (CartProvider) • `lib/screens` • `lib/widgets`
