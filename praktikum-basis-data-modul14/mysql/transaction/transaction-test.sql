
USE db_motomind;

-- PERSIAPAN TABEL UJI
-- =========================================

CREATE TABLE pelanggan_uji LIKE pelanggan;
CREATE TABLE servis_uji LIKE servis;
CREATE TABLE detail_servis_uji LIKE detail_servis;

INSERT INTO pelanggan_uji
SELECT *
FROM pelanggan
ORDER BY id_pelanggan
LIMIT 10;

SELECT * FROM pelanggan_uji;

-- SKENARIO 1: UPDATE + COMMIT
-- =========================================

START TRANSACTION;

UPDATE pelanggan_uji
SET no_whatsapp = '085000000001'
WHERE id_pelanggan = 'PLG-001';

SELECT id_pelanggan, no_whatsapp
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

COMMIT;

SELECT id_pelanggan, no_whatsapp
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

-- SKENARIO 2: UPDATE + ROLLBACK
-- =========================================

START TRANSACTION;

UPDATE pelanggan_uji
SET no_whatsapp = '085999999999'
WHERE id_pelanggan = 'PLG-001';

SELECT id_pelanggan, no_whatsapp
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

ROLLBACK;

SELECT id_pelanggan, no_whatsapp
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

-- SKENARIO 3: BEBERAPA OPERASI + COMMIT
-- =========================================

START TRANSACTION;

INSERT INTO servis_uji
    (no_servis, tanggal_servis, plat_nomor, id_bengkel)
VALUES
    ('SRV-UJI-001', CURDATE(), '[PLAT_VALID]', '[ID_BENGKEL_VALID]');

INSERT INTO detail_servis_uji
    (no_servis, id_jenis_servis)
VALUES
    ('SRV-UJI-001', '[ID_JENIS_SERVIS_VALID]');

UPDATE pelanggan_uji
SET total_layanan_servis = total_layanan_servis + 1
WHERE id_pelanggan = 'PLG-001';

COMMIT;

SELECT * FROM servis_uji;
SELECT * FROM detail_servis_uji;

SELECT id_pelanggan, total_layanan_servis
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

-- SKENARIO 4: TRANSAKSI DENGAN KESALAHAN
-- =========================================

START TRANSACTION;

UPDATE pelanggan_uji
SET total_layanan_servis = total_layanan_servis + 1
WHERE id_pelanggan = 'PLG-001';

-- INSERT duplikat untuk memicu Error 1062
INSERT INTO servis_uji
    (no_servis, tanggal_servis, plat_nomor, id_bengkel)
VALUES
    ('SRV-UJI-001', CURDATE(), '[PLAT_VALID]', '[ID_BENGKEL_VALID]');

SELECT id_pelanggan, total_layanan_servis
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

ROLLBACK;

SELECT id_pelanggan, total_layanan_servis
FROM pelanggan_uji
WHERE id_pelanggan = 'PLG-001';

-- PEMBERSIHAN TABEL UJI
DROP TABLE pelanggan_uji, servis_uji, detail_servis_uji;

