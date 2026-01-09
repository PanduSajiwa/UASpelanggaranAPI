<?php

namespace App\Controllers;

use App\Models\UserModel;
use Firebase\JWT\JWT;
use Firebase\JWT\Key;

class AuthController extends BaseController
{
    public function login()
    {
        $data = $this->request->getJSON(true);

        // Validate input
        if (!$data || !isset($data['username']) || !isset($data['password'])) {
            return $this->response->setStatusCode(400)->setJSON([
                'status' => false,
                'message' => 'Username and password are required'
            ]);
        }

        $userModel = new UserModel();
        $user = $userModel->where('username', $data['username'])->first();

        if (!$user || !password_verify($data['password'], $user['password'])) {
            return $this->response->setStatusCode(401)->setJSON([
                'status' => false,
                'message' => 'Invalid username or password'
            ]);
        }

        $payload = [
            'iat' => time(),
            'exp' => time() + (60 * 60 * 24 * 2), // 2 hari
            'uid' => $user['id'],
            'username' => $user['username']
        ];

        $token = JWT::encode($payload, env('JWT_SECRET'), 'HS256');

        // Remove password from user data
        unset($user['password']);

        return $this->response->setJSON([
            'status' => true,
            'message' => 'Login successful',
            'data' => [
                'token' => $token,
                'user' => $user
            ]
        ]);
    }
}
