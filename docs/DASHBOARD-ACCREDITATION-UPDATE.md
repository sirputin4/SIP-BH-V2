# SIP-BH V2 — Dashboard & Akreditasi PBH Update

## Perubahan frontend
- Dashboard Admin memisahkan jumlah penerima unik layanan terverifikasi menjadi Litigasi dan Nonlitigasi untuk tahun yang dipilih.
- Dashboard Admin menampilkan jumlah PBH aktif dengan akreditasi A, B, dan C.
- Dashboard Admin menampilkan akreditasi yang berakhir pada tahun terpilih, tahun berikutnya, dan yang sudah kedaluwarsa.
- Form Data PBH menambahkan peringkat A/B/C dan tahun akhir masa berlaku. `accreditation_year` yang sudah ada tetap dipakai sebagai tahun mulai.
- Profil PBH menampilkan peringkat serta periode akreditasi.
- Ukuran teks tabel, label, tombol, dan form diperbesar agar daftar PBH lebih mudah dibaca.

## Urutan penerapan
1. Buat backup database Supabase terlebih dahulu.
2. Buka Supabase Dashboard → SQL Editor.
3. Jalankan `supabase/migration_accreditation_period.sql`.
4. Di repo lokal, salin `src/App.jsx` dan `src/styles.css` dari paket update ini ke repo aktif. Jangan menimpa seluruh folder repo atau `.git`.
5. Jalankan `npm install` jika dependensi belum tersedia, lalu `npm run build`.
6. Jika build berhasil, commit dan push ke GitHub seperti proses deployment sebelumnya.
7. Setelah deployment, buka Data PBH dan lengkapi peringkat serta tahun akhir akreditasi berdasarkan dokumen resmi masing-masing PBH.

## Definisi angka pada Dashboard
- Penerima Litigasi / Nonlitigasi adalah jumlah **penerima unik** yang mempunyai minimal satu layanan dengan status `verified` pada tahun terpilih. Satu penerima yang memiliki kedua jenis layanan dapat dihitung pada kedua kategori.
- Komposisi A/B/C dan indikator masa berlaku hanya menghitung PBH aktif dengan status `Terakreditasi`.
- `Berakhir tahun [pilihan]` dan `Berakhir tahun berikutnya` mengikuti tahun filter Dashboard. `Sudah kedaluwarsa` berarti tahun akhir masa berlaku lebih kecil daripada tahun filter.
- Migrasi tidak mengisi nilai peringkat atau tahun akhir secara otomatis. Data harus dimasukkan sesuai dokumen akreditasi, tidak boleh ditebak.

## Catatan validasi
Build aplikasi perlu dijalankan pada komputer pengembang karena paket dependensi proyek tidak disertakan dalam arsip ini dan lingkungan pembuatan tidak memiliki akses internet untuk mengunduh dependensi.
