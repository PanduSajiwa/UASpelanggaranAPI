-- Fix Missing Nama Pelanggar Data
-- This script updates records that have NULL or empty nama_pelanggar values

USE pelanggaran_db;

-- Update records where nama_pelanggar is NULL or empty
UPDATE pelanggaran 
SET nama_pelanggar = CONCAT('User ', id) 
WHERE nama_pelanggar IS NULL OR nama_pelanggar = '';

-- Show the updated records
SELECT * FROM pelanggaran ORDER BY id;
