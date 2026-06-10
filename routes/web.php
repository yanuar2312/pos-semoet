<?php

use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

// Ini jalur utama, jika user membuka localhost:8000/login
Route::get('/login', function () {
    return Inertia::render('Login'); // Laravel akan otomatis memanggil file Pages/Login.jsx kamu!
});

// Ini jalur untuk Dashboard nanti (kita siapkan dulu)
Route::get('/dashboard', function () {
    return Inertia::render('Dashboard');
});
