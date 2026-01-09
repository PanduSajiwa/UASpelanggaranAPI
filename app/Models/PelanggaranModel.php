<?php

namespace App\Models;

use CodeIgniter\Model;

class PelanggaranModel extends Model
{
    protected $table = 'pelanggaran';
    protected $allowedFields = [
        'jenis_pelanggaran',
        'lokasi',
        'tanggal',
        'waktu',
        'keterangan'
    ];
}
