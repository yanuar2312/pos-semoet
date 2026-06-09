<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Carbon\Carbon;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Outlet
        DB::table('outlets')->insert([
            'name' => 'Semoet Cafe',
            'address' => 'Jl. Margonda Raya No. 123, Depok',
            'phone' => '021-12345678',
            'is_active' => true,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // 2. Users
        DB::table('users')->insert([
            [
                'name' => 'Admin Semoet',
                'email' => 'admin@semoet.com',
                'password' => Hash::make('password'),
                'role' => 'admin',
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Fauzan Falah',
                'email' => 'kasir@semoet.com',
                'password' => Hash::make('password'),
                'role' => 'kasir',
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);

        // 3. Kategori
        $categories = ['Minuman', 'Makanan', 'Dessert', 'Snack', 'Paket'];
        foreach ($categories as $cat) {
            DB::table('categories')->insert([
                'name' => $cat,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        // 4. Supplier
        DB::table('suppliers')->insert([
            [
                'name' => 'Supplier Kopi Nusantara',
                'contact' => 'Budi',
                'phone' => '08123456789',
                'address' => 'Jakarta Selatan',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'name' => 'Distributor Bahan Makanan',
                'contact' => 'Sari',
                'phone' => '08987654321',
                'address' => 'Depok',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);

        // 5. Produk
        $products = [
            ['name' => 'Kopi Susu', 'category_id' => 1, 'supplier_id' => 1, 'cost_price' => 8000,  'sell_price' => 18000, 'stock' => 50],
            ['name' => 'Es Teh Manis', 'category_id' => 1, 'supplier_id' => 1, 'cost_price' => 3000,  'sell_price' => 8000,  'stock' => 80],
            ['name' => 'Cappuccino', 'category_id' => 1, 'supplier_id' => 1, 'cost_price' => 10000, 'sell_price' => 22000, 'stock' => 40],
            ['name' => 'Matcha Latte', 'category_id' => 1, 'supplier_id' => 1, 'cost_price' => 12000, 'sell_price' => 25000, 'stock' => 30],
            ['name' => 'Mie Goreng', 'category_id' => 2, 'supplier_id' => 2, 'cost_price' => 12000, 'sell_price' => 25000, 'stock' => 35],
            ['name' => 'Nasi Goreng', 'category_id' => 2, 'supplier_id' => 2, 'cost_price' => 15000, 'sell_price' => 30000, 'stock' => 25],
            ['name' => 'Roti Bakar', 'category_id' => 2, 'supplier_id' => 2, 'cost_price' => 8000,  'sell_price' => 15000, 'stock' => 4],
            ['name' => 'Pisang Goreng', 'category_id' => 3, 'supplier_id' => 2, 'cost_price' => 5000,  'sell_price' => 12000, 'stock' => 3],
            ['name' => 'Kentang Goreng', 'category_id' => 4, 'supplier_id' => 2, 'cost_price' => 7000,  'sell_price' => 15000, 'stock' => 20],
            ['name' => 'Paket Hemat A', 'category_id' => 5, 'supplier_id' => 2, 'cost_price' => 20000, 'sell_price' => 38000, 'stock' => 15],
        ];

        foreach ($products as $product) {
            DB::table('products')->insert([
                'name' => $product['name'],
                'category_id' => $product['category_id'],
                'supplier_id' => $product['supplier_id'],
                'cost_price' => $product['cost_price'],
                'sell_price' => $product['sell_price'],
                'stock' => $product['stock'],
                'stock_min' => 5,
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }

        // 6. Transaksi dummy 7 hari terakhir
        $methods = ['tunai', 'qris', 'transfer'];
        $invoiceNum = 41;

        for ($day = 6; $day >= 0; $day--) {
            $date = Carbon::now()->subDays($day);
            $jumlahTrx = rand(3, 6);

            for ($t = 0; $t < $jumlahTrx; $t++) {
                $invoiceNo = 'INV/' . $date->format('Y') . '/' . str_pad($invoiceNum++, 5, '0', STR_PAD_LEFT);
                $method = $methods[array_rand($methods)];
                $subtotal = 0;
                $items = [];

                $jumlahItem = rand(1, 3);
                for ($i = 0; $i < $jumlahItem; $i++) {
                    $productId = rand(1, 10);
                    $qty = rand(1, 3);
                    $product = DB::table('products')->find($productId);
                    $itemSubtotal = $product->sell_price * $qty;
                    $subtotal += $itemSubtotal;
                    $items[] = [
                        'product_id' => $productId,
                        'qty' => $qty,
                        'unit_price' => $product->sell_price,
                        'cost_price' => $product->cost_price,
                        'discount' => 0,
                        'subtotal' => $itemSubtotal,
                        'created_at' => $date,
                        'updated_at' => $date,
                    ];
                }

                $trxId = DB::table('transactions')->insertGetId([
                    'user_id' => 2,
                    'outlet_id' => 1,
                    'invoice_no' => $invoiceNo,
                    'subtotal' => $subtotal,
                    'discount_amount' => 0,
                    'total' => $subtotal,
                    'payment_method' => $method,
                    'status' => 'selesai',
                    'created_at' => $date,
                    'updated_at' => $date,
                ]);

                foreach ($items as $item) {
                    $item['transaction_id'] = $trxId;
                    DB::table('transaction_items')->insert($item);
                }
            }
        }
    }
}