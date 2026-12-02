-- Soal SQL 1
--
-- tabel:
-- users (id, name, role)
-- absensi (id, user_id, tanggal, status)
--
-- 1. tampilkan seluruh user dengan role operator
SELECT id, NAME, email, ROLE, is_active, last_login_at FROM users WHERE users.role = 'operator';

-- 2. hitung total kehadiran (status H) untuk setiap user
SELECT COUNT(*), u.name FROM users u LEFT join absensi a ON u.id = a.user_id WHERE a.status = 'H' GROUP BY a.user_id;


-- 3. Tampilkan user yang tidak pernah memiliki absensi hadir
SELECT u.name FROM users u join absensi a ON u.id = a.user_id WHERE a.status != 'H';

-- Soal SQL 2
--
-- Rekap absensi per user
--
-- query sql native dengan kolom jumlah hadir, izin, dan tanpa keterangan
-- gunakan fungsi agregasi + kondisi logika dalam satu query

SELECT u.id, u.name, th.total as total_hadir, ti.total as total_izin, ttk.total as total_tanpa_keterangan FROM users u
LEFT JOIN (SELECT COUNT(*) AS total, a.user_id FROM absensi a WHERE a.status = 'H' GROUP BY a.user_id) as th ON u.id = th.user_id
LEFT JOIN (SELECT COUNT(*) AS total, a.user_id FROM absensi a WHERE a.status = 'I' GROUP BY a.user_id) as ti ON u.id = ti.user_id
LEFT JOIN (SELECT COUNT(*) AS total, a.user_id FROM absensi a WHERE a.status = 'TK' GROUP BY a.user_id) as ttk ON u.id = ttk.user_id;
