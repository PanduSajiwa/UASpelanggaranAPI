<?php

namespace App\Models;

use CodeIgniter\Model;

class ObjekMelintasModel extends Model
{
    protected $table = 'objek_melintas';
    protected $allowedFields = [
        'nama_objek',
        'jenis_objek',
        'plat_nomor',
        'waktu_melintas',
        'lokasi',
        'kecepatan'
    ];
}
