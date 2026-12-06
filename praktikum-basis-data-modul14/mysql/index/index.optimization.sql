USE db_motomind;

-- Membuat indeks pada kolom tanggal_servis
CREATE INDEX idx_servis_tanggal
ON servis(tanggal_servis);

-- Memperbarui statistik tabel
ANALYZE TABLE servis;

-- Memeriksa indeks yang tersedia
SHOW INDEX FROM servis;
