# 📝 Changelog

Semua perubahan penting pada proyek ini akan didokumentasikan dalam file ini.

Format berdasarkan [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
dan proyek ini mengikuti [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Fitur menu embed auto-update setiap 1 menit
- Command `!menu` untuk membuat menu embed
- Command `!updatemenu` untuk update manual
- Command `!removemenu` untuk hapus menu
- Struktur proyek yang terorganisir
- Pemisahan file untuk Android/Termux dan Windows
- File dokumentasi lengkap (README, CONTRIBUTING, LICENSE, CHANGELOG)
- File .gitignore untuk proyek

### Changed
- Interval update dari 5 menit menjadi 1 menit
- Perbaikan error `trigger_typing()` deprecated
- Update semua script untuk struktur folder baru
- Perbaikan path file di semua script

### Fixed
- Error `AttributeError: 'Context' object has no attribute 'trigger_typing'`
- Indentation error di beberapa file
- Path file yang tidak sesuai dengan struktur baru

## [1.0.0] - 2025-08-27

### Added
- Bot Discord dengan integrasi GTID API
- Command dasar: `!gtid`, `!players`, `!price`, `!mods`
- Command utility: `!ping`, `!invite`, `!help`
- Auto-update status bot setiap 1 menit
- Support untuk Android/Termux dan Windows
- Script setup dan monitoring untuk kedua platform
- Error handling yang robust
- Background running capability

### Features
- **Player Statistics**: Informasi jumlah pemain online real-time
- **Price Tracking**: Harga DL terkini dengan timestamp
- **Mod Status**: Status mod dengan emoji indicator
- **Real-time Updates**: Update otomatis setiap 1 menit
- **Multi-platform**: Support Android/Termux dan Windows
- **Background Running**: Dapat berjalan di background
- **Auto-restart**: Script restart otomatis jika crash

### Technical
- Python 3.7+ compatibility
- Discord.py 2.3.2
- Requests library untuk API calls
- Async/await pattern
- Task loops untuk background updates
- Embed messages untuk tampilan yang menarik

---

## 📋 Legend

- **Added** untuk fitur baru
- **Changed** untuk perubahan pada fitur yang sudah ada
- **Deprecated** untuk fitur yang akan dihapus
- **Removed** untuk fitur yang dihapus
- **Fixed** untuk bug fixes
- **Security** untuk security fixes
