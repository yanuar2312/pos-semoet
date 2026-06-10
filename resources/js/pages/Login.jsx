import React, { useState } from 'react';

export default function Login() {
    // Ini namanya 'state' untuk menyimpan apa yang diketik user
    const [username, setUsername] = useState('');
    const [password, setPassword] = useState('');

    const handleSubmit = (e) => {
        e.preventDefault();
        // Nanti di sini kita taruh logika untuk mengirim data ke Laravel
        console.log('Mencoba login dengan:', username, password);
    };

    return (
        <div className="min-h-screen flex items-center justify-center bg-[#1e1b29] p-4">
            {/* Kartu Login */}
            <div className="bg-[#2d263f] p-8 rounded-2xl shadow-xl w-full max-w-md border border-[#3d3556]">
                
                {/* Logo & Judul */}
                <div className="text-center mb-8">
                    <div className="text-amber-400 text-4xl mb-2">
                        <i className="fa-solid fa-mug-hot"></i>
                    </div>
                    <h2 className="text-2xl font-bold text-white tracking-wide">Semoet Cafe</h2>
                    <p className="text-gray-400 text-sm mt-1">Silakan masuk ke akun Anda</p>
                </div>

                {/* Form Input */}
                <form onSubmit={handleSubmit} className="space-y-5">
                    <div>
                        <label className="block text-gray-300 text-sm font-medium mb-2">Username</label>
                        <div className="relative">
                            <span className="absolute inset-y-0 left-0 flex items-center pl-3 text-gray-400">
                                <i className="fa-solid fa-user"></i>
                            </span>
                            <input 
                                type="text" 
                                value={username}
                                onChange={(e) => setUsername(e.target.value)}
                                className="w-full bg-[#1e1b29] text-white pl-10 pr-4 py-3 rounded-xl border border-[#4a3f6b] focus:outline-none focus:border-indigo-500 transition"
                                placeholder="Masukkan username"
                                required
                            />
                        </div>
                    </div>

                    <div>
                        <label className="block text-gray-300 text-sm font-medium mb-2">Password</label>
                        <div className="relative">
                            <span className="absolute inset-y-0 left-0 flex items-center pl-3 text-gray-400">
                                <i className="fa-solid fa-lock"></i>
                            </span>
                            <input 
                                type="password" 
                                value={password}
                                onChange={(e) => setPassword(e.target.value)}
                                className="w-full bg-[#1e1b29] text-white pl-10 pr-4 py-3 rounded-xl border border-[#4a3f6b] focus:outline-none focus:border-indigo-500 transition"
                                placeholder="Masukkan password"
                                required
                            />
                        </div>
                    </div>

                    {/* Lupa Kata Sandi */}
                    <div className="text-right">
                        <a href="#" className="text-xs text-amber-400 hover:underline">Lupa Kata Sandi?</a>
                    </div>

                    {/* Tombol Masuk */}
                    <button 
                        type="submit" 
                        className="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-semibold py-3 rounded-xl shadow-lg shadow-indigo-600/30 transition duration-200 mt-2"
                    >
                        Masuk
                    </button>

                    {/* Tombol Buat Akun */}
                    <button 
                        type="button" 
                        className="w-full bg-transparent border border-amber-500 hover:bg-amber-500/10 text-amber-400 font-semibold py-3 rounded-xl transition duration-200"
                    >
                        Buat Akun
                    </button>
                </form>
            </div>
        </div>
    );
}