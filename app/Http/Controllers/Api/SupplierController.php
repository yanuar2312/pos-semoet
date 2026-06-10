<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Supplier;
use Illuminate\Http\Request;

class SupplierController extends Controller
{
    public function index()
    {
        $suppliers = Supplier::withCount('products')->get();
        return response()->json(['success' => true, 'data' => $suppliers]);
    }

    public function store(Request $request)
    {
        $request->validate(['name' => 'required|string|max:100']);
        $supplier = Supplier::create($request->only('name', 'contact', 'phone', 'address'));
        return response()->json(['success' => true, 'message' => 'Supplier berhasil ditambahkan.', 'data' => $supplier], 201);
    }

    public function show(Supplier $supplier)
    {
        return response()->json(['success' => true, 'data' => $supplier]);
    }

    public function update(Request $request, Supplier $supplier)
    {
        $request->validate(['name' => 'required|string|max:100']);
        $supplier->update($request->only('name', 'contact', 'phone', 'address'));
        return response()->json(['success' => true, 'message' => 'Supplier berhasil diupdate.', 'data' => $supplier]);
    }

    public function destroy(Supplier $supplier)
    {
        $supplier->delete();
        return response()->json(['success' => true, 'message' => 'Supplier berhasil dihapus.']);
    }
}