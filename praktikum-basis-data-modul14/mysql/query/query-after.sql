USE db_motomind;

SELECT
    p.id_pelanggan,
    p.nama_pelanggan,
    COUNT(ds.id_jenis_servis) AS total_layanan
FROM pelanggan p
JOIN kendaraan k
    ON p.id_pelanggan = k.id_pelanggan
JOIN servis s
    ON k.plat_nomor = s.plat_nomor
JOIN detail_servis ds
    ON s.no_servis = ds.no_servis
WHERE s.tanggal_servis BETWEEN '2026-01-01' AND '2026-01-31'
GROUP BY
    p.id_pelanggan,
    p.nama_pelanggan
ORDER BY total_layanan DESC
LIMIT 20; 
