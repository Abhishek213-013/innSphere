<?php

namespace App\Http\Controllers;

use Inertia\Inertia;
use Illuminate\Http\Request;

use App\Models\Brand;

class BrandController extends Controller
{

    public function index(Request $request)
    {
        $perPage = $request->per_page ?? 50;

        $brands = Brand::orderBy('id', 'desc')
            ->paginate($perPage)
            ->withQueryString();

        return Inertia::render('BasicSetup/Brand', [
            'brands' => $brands,
            'filters' => $request->only(['search']),
        ]);
    }

    // Show brand by ID
    public function show($id)
    {
        $brand = Brand::find($id);
        if (!$brand) {
            return response()->json(['message' => 'Brand not found'], 404);
        }
        return response()->json($brand);
    }

    // Store new brand
public function store(Request $request)
{
    //dd( $request->all());
    $request->validate([
        'name' => 'required|string|max:255',
    ]);

    $brand = Brand::create([
        'name' => $request->name,
    ]);

    if ($request->isJson == 'json') {
        return response()->json([
            'brand' => $brand
        ]);
    } else {
        return redirect()->back()->with('success', 'Brand created!');
    }
}

    // Update brand by ID
    public function update(Request $request, $id)
    {
        $request->validate([
            'name' => 'required|string|max:255',
        ]);

        $brand = Brand::find($id);
        if (!$brand) {
            return response()->json(['message' => 'Brand not found'], 404);
        }

        $brand->update([
            'name' => $request->name,
        ]);

       return redirect()->back()->with('success', 'Brand updated!');
    }

    // Optional: Delete by ID
    public function destroy($id)
    {
        $brand = Brand::find($id);
        if (!$brand) {
            return response()->json(['message' => 'Brand not found'], 404);
        }

        $brand->delete();
         return redirect()->back()->with('success', 'Brand deleted!');
    }
}
