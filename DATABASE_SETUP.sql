-- Database Setup for Pelanggaran System
-- Create database
CREATE DATABASE IF NOT EXISTS pelanggaran_db;
USE pelanggaran_db;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pelanggaran table
CREATE TABLE IF NOT EXISTS pelanggaran (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_pelanggar VARCHAR(255) NOT NULL,
    jenis_pelanggaran VARCHAR(100) NOT NULL,
    lokasi VARCHAR(255),
    tanggal_pelanggaran DATE,
    deskripsi TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Objek Melintas table
CREATE TABLE IF NOT EXISTS objek_melintas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_objek VARCHAR(255) NOT NULL,
    jenis_objek VARCHAR(100) NOT NULL,
    plat_nomor VARCHAR(50),
    waktu_melintas DATETIME,
    lokasi VARCHAR(255),
    kecepatan DECIMAL(5,2),
    foto_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert default admin user (password: "password")
-- Password hash for "password" using PHP password_hash()
INSERT INTO users (username, password, email) VALUES 
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@example.com')
ON DUPLICATE KEY UPDATE username=username;

-- Sample data for testing (optional)
INSERT INTO pelanggaran (nama_pelanggar, jenis_pelanggaran, lokasi, tanggal_pelanggaran, deskripsi, status) VALUES
('John Doe', 'Parkir Sembarangan', 'Jl. Sudirman No. 123', '2026-01-01', 'Parkir di area terlarang', 'pending'),
('Jane Smith', 'Melanggar Rambu', 'Jl. Thamrin No. 45', '2026-01-02', 'Melanggar rambu lalu lintas', 'processed')
ON DUPLICATE KEY UPDATE nama_pelanggar=nama_pelanggar;

INSERT INTO objek_melintas (nama_objek, jenis_objek, plat_nomor, waktu_melintas, lokasi, kecepatan) VALUES
('Mobil Sedan', 'Kendaraan', 'B 1234 XYZ', '2026-01-03 08:30:00', 'Jl. Gatot Subroto', 65.5),
('Motor', 'Kendaraan', 'B 5678 ABC', '2026-01-03 09:15:00', 'Jl. Rasuna Said', 45.2)
ON DUPLICATE KEY UPDATE nama_objek=nama_objek;

