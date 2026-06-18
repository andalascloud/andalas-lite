c# Andalas Lite 🏔️

**Andalas Lite** adalah cetak biru (blueprint) sistem operasi Linux kustom berbasis **Debian Stable (Bookworm)** yang dirancang khusus untuk menghidupkan kembali laptop dengan spesifikasi sangat terbatas: **Prosesor Intel Celeron** dan **RAM 2GB**. 

Sistem ini dikonfigurasi untuk meminimalkan konsumsi RAM (~120MB saat startup), menstabilkan CPU, dan memastikan penjelajahan web tetap lancar tanpa membuat laptop membeku (*hang*).

---

## 🎨 Tampilan Desktop (Wallpaper Sistem)

Wallpaper default Andalas Lite terinspirasi dari keindahan Gunung Kerinci di Sumatra (Andalas), memberikan estetika modern, premium, dan minimalis.

![Andalas Lite Wallpaper](config/includes.chroot/usr/share/backgrounds/andalas/wallpaper.jpg)

---

## 🚀 Fitur Utama & Strategi Optimasi (RAM 2GB & Celeron)

Untuk membuat RAM 2GB terasa seperti 4GB dan mencegah Celeron dari kelambatan akibat beban komputasi modern, Andalas Lite menggunakan strategi optimasi berikut:

### 1. Teknologi Swap Virtual Aktif (zRAM + ZSTD)
*   **Masalah**: Harddisk (HDD) laptop lama sangat lambat. Ketika RAM 2GB penuh, sistem akan menggunakan swap disk (*thrashing*), membuat laptop membeku total.
*   **Solusi**: Mengaktifkan **zRAM** dengan kompresi **ZSTD**. zRAM mengompresi halaman memori yang tidak aktif langsung di RAM. RAM 2GB dikompresi dengan rasio ~1:3, memberikan ruang swap virtual sebesar **3GB** secara instan dan sangat cepat tanpa menyentuh piringan harddisk.

### 2. Pelindung Sistem Beku (EarlyOOM)
*   **Masalah**: Browser modern dapat melahap memori dengan sangat cepat dan memicu penguncian sistem (*kernel freeze*).
*   **Solusi**: Mengaktifkan **EarlyOOM** daemon. Jika sisa memori RAM + zRAM kritis di bawah 5%, daemon ini akan menghentikan proses terberat (misal: tab browser yang memakan terlalu banyak RAM) secara otomatis sebelum sistem mengalami *freeze*.

### 3. Konfigurasi Khusus Web Browser (Firefox ESR)
*   **Masalah**: Web browser adalah aplikasi terberat saat ini.
*   **Solusi**: Firefox dikonfigurasi secara default dengan modifikasi berikut:
    *   **uBlock Origin Terpasang**: Memblokir ratusan skrip iklan berat untuk menghemat beban CPU Celeron dan menghemat RAM hingga 40%.
    *   **Tab Unloading**: Mengaktifkan auto-unload tab. Tab latar belakang yang tidak dibuka selama beberapa menit akan dinonaktifkan secara otomatis dari RAM dan baru dimuat kembali saat diklik.
    *   **Memory Capping**: Membatasi penggunaan memori cache Firefox maksimum 256MB di RAM.

### 4. Lingkungan Desktop Ringan (Openbox + Tint2 + Rofi)
*   **Solusi**: Menghindari Desktop Environment berat seperti GNOME/KDE. Kami menggunakan **Openbox** (Window Manager) bersama panel **Tint2** dan menu launcher **Rofi**.
*   **Optmasi Grafis (Picom)**: Efek bayangan berat (*shadow*) dan blur latar belakang dimatikan karena sangat memberatkan Intel HD Graphics terintegrasi pada Celeron. Kami menyisakan efek transisi pudar (*fading*) yang ringan agar visual tetap terasa premium dan modern.

---

## 📁 Struktur Repositori

```text
andalas-lite/
├── build.sh                 # Script utama untuk membuat dan merakit ISO
├── README.md                # Dokumentasi panduan instalasi & optimasi
└── config/                  # Konfigurasi sistem live-build
    ├── package-lists/       # Daftar software yang akan dipasang (Openbox, Firefox, dll)
    ├── hooks/               # Script penyesuaian sistem saat kompilasi ISO
    └── includes.chroot/     # Berkas kustom yang akan disalin ke sistem target
        ├── etc/
        │   ├── default/     # Konfigurasi parameter zRAM
        │   ├── sysctl.d/    # Optimasi kernel swap & cache
        │   ├── lightdm/     # Pengaturan login otomatis (auto-login)
        │   └── skel/        # Konfigurasi default pengguna (Openbox, Tint2, Rofi, Firefox)
        └── usr/
            ├── local/bin/   # Script sambutan interaktif (andalas-welcome)
            └── share/       # Wallpaper sistem
```

---

## 🛠️ Cara Merakit ISO (Kompilasi Sendiri)

Proses pembuatan ISO memerlukan sistem operasi berbasis Debian/Ubuntu atau menggunakan Virtual Machine (VM):

1.  **Pasang perkakas pembuat ISO**:
    ```bash
    sudo apt update
    sudo apt install -y live-build squashfs-tools live-boot live-config xorriso isolinux
    ```
2.  **Inisialisasi konfigurasi**:
    Jalankan script setup dari repositori ini:
    ```bash
    chmod +x build.sh
    ./build.sh
    ```
3.  **Mulai proses pembuatan ISO**:
    Masuk ke folder `build/` yang baru terbentuk dan jalankan live-build:
    ```bash
    cd build
    sudo lb clean --purge
    sudo lb build
    ```
4.  Setelah selesai, Anda akan mendapatkan berkas berkstensi `.iso` (misal: `live-image-amd64.hybrid.iso`) yang siap di-flash ke Flashdisk menggunakan BalenaEtcher atau Rufus.

---

## 💾 Alternatif Distro Siap Pakai (Instan)

Jika Anda tidak ingin merakit ISO sendiri dan membutuhkan distro Linux yang **siap diunduh sekarang juga**, berikut adalah rekomendasi terbaik untuk laptop RAM 2GB + Celeron:

1.  **antiX Linux** (Sangat Direkomendasikan)
    *   **RAM saat boot**: ~80 MB.
    *   **Deskripsi**: Distro berbasis Debian tanpa systemd, menggunakan IceWM. Sangat cepat dan responsif pada komputer ultra-tua.
    *   **Unduh**: [antiX Linux Official](https://antixlinux.com/)
2.  **MX Linux (Fluxbox Edition)**
    *   **RAM saat boot**: ~140 MB.
    *   **Deskripsi**: Sangat stabil, ramah pengguna, dilengkapi perkakas kustom MX Tools yang sangat memudahkan konfigurasi sistem.
    *   **Unduh**: [MX Linux Fluxbox](https://mxlinux.org/)
3.  **BunsenLabs Linux (Boron)**
    *   **RAM saat boot**: ~130 MB.
    *   **Deskripsi**: Penerus spiritual CrunchBang Linux. Menggunakan Openbox dengan tampilan minimalis nan elegan yang sangat mirip dengan Andalas Lite.
    *   **Unduh**: [BunsenLabs Linux](https://www.bunsenlabs.org/)
