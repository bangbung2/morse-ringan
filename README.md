# Morse Ringan

Aplikasi kode Morse super ringan untuk Android — **±21 KB**, jalan penuh **offline**, tanpa izin internet, tanpa iklan. Versi web satu file juga disertakan di folder `web/`.

## Fitur

- **Encode** — ketik teks, langsung diubah ke kode Morse; tombol putar memutar nada beep.
- **Decode** — tempel kode Morse, terbaca jadi teks; ada pad tap manual (tombol titik/garis).
- **Kamus** — 26 huruf + angka 0–9 (ketuk untuk didengarkan) dan pohon Morse.
- **Suara native Android** (AudioTrack) + getaran + lampu LED layar yang berkedip sesuai nada.
- Kecepatan (WPM) dan frekuensi nada (Hz) bisa diatur.

## Unduh & pasang

1. Buka halaman [Releases](https://github.com/bangbung2/morse-ringan/releases).
2. Unduh `Morse-Ringan-v1.0.0.apk`.
3. Buka file APK di HP, izinkan **“Instal dari sumber tidak dikenal”** saat diminta.
4. Minimal Android **7.0 (API 24)**.

> Build sideload (ditandatangani sendiri), bukan dari Google Play.

## Struktur proyek

```
morse-ringan/
├── app/
│   ├── Morse-Ringan.apk        # APK rilis
│   ├── AndroidManifest.xml
│   ├── build.sh                # skrip build manual (aapt2 + d8 + apksigner)
│   ├── assets/morse.html       # UI aplikasi (WebView)
│   ├── res/drawable/ic_morse.xml
│   └── src/com/nux/morse/
│       ├── MainActivity.java   # WebView + jembatan JS→native
│       └── Sound.java          # beep AudioTrack
└── web/morse-code.html         # versi web satu file (browser)
```

## Build manual

Prasyarat: JDK 17, Android SDK `platforms;android-34` dan `build-tools;34.0.0`.

```bash
cd app
bash build.sh   # menghasilkan APK bertanda tangan (debug key)
```

## Lisensi

[MIT](LICENSE) — bebas dipakai, dimodifikasi, dan disebarkan.
