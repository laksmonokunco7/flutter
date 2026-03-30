# Panduan Setup Icon UMKMart

## Langkah-langkah:

### Opsi 1: Menggunakan Gambar Logo yang Anda Upload

1. **Simpan gambar logo** yang Anda upload tadi dengan nama `icon.png` di folder:
   ```
   assets/icon/icon.png
   ```

2. **Buat versi foreground** untuk Android Adaptive Icon:
   - Simpan gambar logo (tanpa padding) sebagai `icon_foreground.png` di folder yang sama

3. **Install package** dan **generate icons**:
   ```bash
   flutter pub get
   flutter pub run flutter_launcher_icons
   ```

### Opsi 2: Menggunakan SVG (sudah disediakan)

Jika ingin menggunakan file SVG yang sudah saya buat (`assets/icon/icon.svg`), Anda perlu convert ke PNG terlebih dahulu:

**Menggunakan tool online:**
- Buka: https://convertio.co/svg-png/
- Upload file `assets/icon/icon.svg`
- Set ukuran: 1024x1024px
- Download dan simpan sebagai `icon.png` dan `icon_foreground.png`

**Atau menggunakan command line (jika punya ImageMagick):**
```bash
# Install ImageMagick (jika belum)
brew install imagemagick

# Convert SVG to PNG
convert -background none -density 1024 -resize 1024x1024 assets/icon/icon.svg assets/icon/icon.png
convert -background none -density 1024 -resize 1024x1024 assets/icon/icon.svg assets/icon/icon_foreground.png
```

### Setelah file PNG tersedia:

4. **Generate launcher icons:**
   ```bash
   flutter pub get
   flutter pub run flutter_launcher_icons
   ```

5. **Rebuild aplikasi:**
   ```bash
   flutter clean
   flutter run
   ```

## Catatan:
- Icon utama (`icon.png`): Ukuran minimal 1024x1024px
- Icon foreground (`icon_foreground.png`): Untuk Android adaptive icon
- Background color: Putih (#FFFFFF) untuk adaptive icon

## Struktur File:
```
umkmart/
├── assets/
│   └── icon/
│       ├── icon.png          # ← Simpan gambar logo di sini (1024x1024px)
│       ├── icon_foreground.png  # ← Versi foreground untuk Android
│       └── icon.svg          # ← SVG template (sudah ada)
└── pubspec.yaml              # ← Sudah dikonfigurasi
```
