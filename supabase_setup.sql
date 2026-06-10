-- SQL Setup Script untuk Aplikasi Web Absen QR Supabase
-- Salin dan jalankan script ini di Supabase SQL Editor Anda.

-- =========================================================================
-- 1. MENONAKTIFKAN ROW LEVEL SECURITY (RLS)
-- =========================================================================
-- RLS aktif secara default di Supabase dan memblokir permintaan dari klien (anon key).
-- Untuk kemudahan pengembangan awal, kita nonaktifkan RLS pada tabel-tabel berikut.
-- (Untuk produksi, Anda bisa membuat RLS Policy yang sesuai).

ALTER TABLE IF EXISTS public.admins DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.profiles DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.check_in_logs DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.gates DISABLE ROW LEVEL SECURITY;

-- =========================================================================
-- 2. PENYIAPAN TABEL & DATA DEFAULT
-- =========================================================================

-- Tambahkan akun admin default untuk pengujian jika belum ada
-- Kredensial ini digunakan untuk masuk ke halaman portal /admin
INSERT INTO public.admins (username, password)
VALUES ('admin', 'admin123')
ON CONFLICT (username) DO NOTHING;

-- Tambahkan data Pintu/Gerbang default
INSERT INTO public.gates (id, name, type)
VALUES 
  ('Gate A (Laki-laki)', 'Gate A', 'Laki-laki'),
  ('Gate A (Perempuan)', 'Gate A', 'Perempuan'),
  ('Gate B (Laki-laki)', 'Gate B', 'Laki-laki'),
  ('Gate B (Perempuan)', 'Gate B', 'Perempuan'),
  ('Gate C (Laki-laki)', 'Gate C', 'Laki-laki'),
  ('Gate C (Perempuan)', 'Gate C', 'Perempuan')
ON CONFLICT (id) DO NOTHING;

-- =========================================================================
-- 3. CONTOH POLICY RLS JIKA INGIN TETAP MENGAKTIFKAN RLS (PILIHAN)
-- =========================================================================
-- Jika Anda ingin RLS tetap aktif (ENABLE ROW LEVEL SECURITY), silakan jalankan 
-- blok perintah di bawah ini setelah mengaktifkan kembali RLS.
/*
-- Aktifkan RLS
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.check_in_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gates ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.admins ENABLE ROW LEVEL SECURITY;

-- Policy untuk PROFILES:
-- Izinkan semua orang membaca data profil (untuk pencarian scan)
CREATE POLICY "Allow public read profiles" ON public.profiles FOR SELECT USING (true);
-- Izinkan pengguna memasukkan data profil mereka sendiri pada saat registrasi
CREATE POLICY "Allow public insert profiles" ON public.profiles FOR INSERT WITH CHECK (true);
-- Izinkan pembaruan profil (misal saat check-in sukses)
CREATE POLICY "Allow public update profiles" ON public.profiles FOR UPDATE USING (true);

-- Policy untuk CHECK_IN_LOGS:
-- Izinkan pembacaan log secara publik
CREATE POLICY "Allow public read logs" ON public.check_in_logs FOR SELECT USING (true);
-- Izinkan pembuatan log baru secara publik
CREATE POLICY "Allow public insert logs" ON public.check_in_logs FOR INSERT WITH CHECK (true);

-- Policy untuk GATES:
-- Izinkan membaca daftar pintu secara publik
CREATE POLICY "Allow public read gates" ON public.gates FOR SELECT USING (true);
-- Izinkan pengubahan data pintu
CREATE POLICY "Allow public all gates" ON public.gates FOR ALL USING (true);

-- Policy untuk ADMINS:
-- Izinkan pembacaan data admin secara publik untuk verifikasi login
CREATE POLICY "Allow public read admins" ON public.admins FOR SELECT USING (true);
*/
