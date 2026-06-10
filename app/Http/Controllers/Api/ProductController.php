<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function index()
    {
        $products = Product::with(['category', 'supplier'])
            ->where('is_active', true)
            ->get();
        return response()->json(['success' => true, 'data' => $products]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'category_id' => 'required|exists:categories,id',
            'sell_price' => 'required|numeric|min:0',
            'cost_price' => 'required|numeric|min:0',
            'stock' => 'required|integer|min:0',
        ]);

        $product = Product::create($request->all());
        return response()->json(['success' => true, 'message' => 'Produk berhasil ditambahkan.', 'data' => $product], 201);
    }

    public function show(Product $product)
    {
        return response()->json(['success' => true, 'data' => $product->load(['category', 'supplier'])]);
    }

    public function update(Request $request, Product $product)
    {
        $request->validate([
            'name' => 'required|string|max:100',
            'sell_price' => 'required|numeric|min:0',
            'cost_price' => 'required|numeric|min:0',
        ]);

        $product->update($request->all());
        return response()->json(['success' => true, 'message' => 'Produk berhasil diupdate.', 'data' => $product]);
    }

    public function destroy(Product $product)
    {
        $product->update(['is_active' => false]);
        return response()->json(['success' => true, 'message' => 'Produk berhasil dinonaktifkan.']);
    }

    public function lowStock()
    {
        $products = Product::where('stock', '<=', \DB::raw('stock_min'))
            ->where('is_active', true)
            ->get();
        return response()->json(['success' => true, 'data' => $products]);
    }
}