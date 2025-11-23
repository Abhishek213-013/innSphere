<?php

namespace App\Http\Controllers\Print;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\PrintSetup;

class PrintLayoutController extends Controller
{
    public function show()
    {
        $layout = PrintSetup::first(); // you can customize this if it’s per branch, etc.

        return response()->json([
            'layout' => $layout
        ]);
    }
}
