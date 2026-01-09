-- Insert Data for Objek Melintas Table
USE pelanggaran_db;

-- Example 1: Complete data with all fields
INSERT INTO objek_melintas (nama_objek, jenis_objek, plat_nomor, lokasi, waktu_melintas, kecepatan) 
VALUES 
('Toyota Avanza', 'Mobil', 'B 1234 ABC', 'Jl. Sudirman No. 123', '2026-01-04 08:30:00', 65.5);

-- Example 2: Honda Beat (Motor)
INSERT INTO objek_melintas (nama_objek, jenis_objek, plat_nomor, lokasi, waktu_melintas, kecepatan) 
VALUES 
('Honda Beat', 'Motor', 'B 5678 XYZ', 'Jl. Thamrin No. 45', '2026-01-04 09:15:00', 45.0);

-- Example 3: Mitsubishi Fuso (Truk)
INSERT INTO objek_melintas (nama_objek, jenis_objek, plat_nomor, lokasi, waktu_melintas, kecepatan) 
VALUES 
('Mitsubishi Fuso', 'Truk', 'B 9012 DEF', 'Jl. Gatot Subroto Km 5', '2026-01-04 10:00:00', 50.0);

-- Example 4: With minimal data (optional fields can be NULL)
INSERT INTO objek_melintas (nama_objek, jenis_objek) 
VALUES 
('Yamaha NMax', 'Motor');

-- Example 5: Bulk insert - multiple records at once
INSERT INTO objek_melintas (nama_objek, jenis_objek, plat_nomor, lokasi, waktu_melintas, kecepatan) 
VALUES 
('Daihatsu Xenia', 'Mobil', 'B 1111 AAA', 'Jl. Rasuna Said No. 10', '2026-01-04 11:00:00', 60.0),
('Suzuki Ertiga', 'Mobil', 'B 2222 BBB', 'Jl. Kuningan Raya', '2026-01-04 11:15:00', 55.0),
('Hino Ranger', 'Truk', 'B 3333 CCC', 'Jl. MT Haryono', '2026-01-04 11:30:00', 45.0);

-- Verify the inserted data
SELECT * FROM objek_melintas ORDER BY id DESC LIMIT 10;
