<?php

namespace App\Controllers;

use App\Models\ObjekMelintasModel;

class ObjekMelintasController extends BaseController
{
    protected $model;

    public function __construct()
    {
        $this->model = new ObjekMelintasModel();
    }

    public function index()
    {
        $page = $this->request->getGet('page') ?? 1;
        $perPage = 20;

        $data = $this->model->paginate($perPage, 'default', $page);
        $pager = $this->model->pager;

        return $this->response->setJSON([
            'status' => true,
            'data' => $data,
            'pagination' => [
                'current_page' => $pager->getCurrentPage(),
                'total_pages' => $pager->getPageCount(),
                'per_page' => $perPage,
                'total' => $pager->getTotal()
            ]
        ]);
    }

    public function show($id)
    {
        $data = $this->model->find($id);

        if (!$data) {
            return $this->response->setStatusCode(404)->setJSON([
                'status' => false,
                'message' => 'Data tidak ditemukan'
            ]);
        }

        return $this->response->setJSON([
            'status' => true,
            'data' => $data
        ]);
    }

    public function store()
    {
        $data = $this->request->getJSON(true);

        // Validate input
        if (!$data || empty($data['nama_objek']) || empty($data['jenis_objek'])) {
            return $this->response->setStatusCode(400)->setJSON([
                'status' => false,
                'message' => 'Data tidak lengkap'
            ]);
        }

        $id = $this->model->insert($data);

        if (!$id) {
            return $this->response->setStatusCode(500)->setJSON([
                'status' => false,
                'message' => 'Gagal menambahkan data'
            ]);
        }

        return $this->response->setStatusCode(201)->setJSON([
            'status' => true,
            'message' => 'Objek melintas berhasil ditambahkan',
            'data' => ['id' => $id]
        ]);
    }

    public function update($id)
    {
        $data = $this->request->getJSON(true);

        // Check if data exists
        if (!$this->model->find($id)) {
            return $this->response->setStatusCode(404)->setJSON([
                'status' => false,
                'message' => 'Data tidak ditemukan'
            ]);
        }

        $updated = $this->model->update($id, $data);

        if (!$updated) {
            return $this->response->setStatusCode(500)->setJSON([
                'status' => false,
                'message' => 'Gagal mengupdate data'
            ]);
        }

        return $this->response->setJSON([
            'status' => true,
            'message' => 'Objek melintas berhasil diupdate'
        ]);
    }

    public function delete($id)
    {
        // Check if data exists
        if (!$this->model->find($id)) {
            return $this->response->setStatusCode(404)->setJSON([
                'status' => false,
                'message' => 'Data tidak ditemukan'
            ]);
        }

        $deleted = $this->model->delete($id);

        if (!$deleted) {
            return $this->response->setStatusCode(500)->setJSON([
                'status' => false,
                'message' => 'Gagal menghapus data'
            ]);
        }

        return $this->response->setJSON([
            'status' => true,
            'message' => 'Objek melintas berhasil dihapus'
        ]);
    }
}
