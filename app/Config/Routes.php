<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'Home::index');

// Handle OPTIONS requests for CORS preflight
$routes->options('api/(:any)', function () {
    return service('response')
        ->setHeader('Access-Control-Allow-Origin', 'http://localhost:5173')
        ->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization, X-Requested-With, Accept')
        ->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE')
        ->setHeader('Access-Control-Max-Age', '3600')
        ->setStatusCode(200);
});

$routes->options('api/(:any)/(:any)', function () {
    return service('response')
        ->setHeader('Access-Control-Allow-Origin', 'http://localhost:5173')
        ->setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization, X-Requested-With, Accept')
        ->setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS, PUT, DELETE')
        ->setHeader('Access-Control-Max-Age', '3600')
        ->setStatusCode(200);
});

// API routes group
$routes->group('api', function ($routes) {
    // Auth routes (no JWT required)
    $routes->post('auth/login', 'AuthController::login');

    // Protected routes (JWT required)
    $routes->group('', ['filter' => 'jwt'], function ($routes) {
        // Pelanggaran routes
        $routes->get('pelanggaran', 'PelanggaranController::index');
        $routes->get('pelanggaran/(:num)', 'PelanggaranController::show/$1');
        $routes->post('pelanggaran', 'PelanggaranController::store');
        $routes->put('pelanggaran/(:num)', 'PelanggaranController::update/$1');
        $routes->delete('pelanggaran/(:num)', 'PelanggaranController::delete/$1');

        // Objek Melintas routes
        $routes->get('objek-melintas', 'ObjekMelintasController::index');
        $routes->get('objek-melintas/(:num)', 'ObjekMelintasController::show/$1');
        $routes->post('objek-melintas', 'ObjekMelintasController::store');
        $routes->put('objek-melintas/(:num)', 'ObjekMelintasController::update/$1');
        $routes->delete('objek-melintas/(:num)', 'ObjekMelintasController::delete/$1');
    });
});
