<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use App\Models\PrintSetup;
use Illuminate\Support\Facades\Auth;

class PrintSetupController extends Controller
{
    public function show()
    {
        $setup = PrintSetup::first();

        if ($setup) {
            $setup->logo_url = $setup->logo ? asset("storage/{$setup->logo}") : null;
            $setup->header_banner_url = $setup->header_banner ? asset("storage/{$setup->header_banner}") : null;
            $setup->footer_banner_url = $setup->footer_banner ? asset("storage/{$setup->footer_banner}") : null;
            $setup->watermark_image_url = $setup->watermark_image ? asset("storage/{$setup->watermark_image}") : null;
        }

        return inertia('BasicSetup/PrintLayoutSetup', [
            'setup' => $setup,
        ]);
    }

    public function storeOrUpdate(Request $request)
    {
        $data = $request->validate([
            'header_type' => 'nullable|string',
            'title' => 'nullable|string',
            'subtitle' => 'nullable|string',
            'brief' => 'nullable|string',
            'footer_type' => 'nullable|string',
            'show_date' => 'nullable|boolean',
            'show_time' => 'nullable|boolean',
            'show_page_number' => 'nullable|boolean',
            'show_printed_by' => 'nullable|boolean',
            'org_mail' => 'nullable|string',
            'org_phone' => 'nullable|string',
            'org_website' => 'nullable|string',
            'org_address' => 'nullable|string',
            'watermark_type' => 'nullable|string',
            'watermark_text' => 'nullable|string',
            'white_print' => 'nullable|boolean',
        ]);

        // Ensure default values for unchecked checkboxes
        $data['show_date'] = $request->boolean('show_date');
        $data['show_time'] = $request->boolean('show_time');
        $data['show_page_number'] = $request->boolean('show_page_number');
        $data['show_printed_by'] = $request->boolean('show_printed_by');
        $data['white_print'] = $request->boolean('white_print');

        // Handle image uploads
        foreach (['logo', 'header_banner', 'footer_banner', 'watermark_image'] as $field) {
            if ($request->hasFile($field)) {
                $data[$field] = $request->file($field)->store("print-assets", "public");
            }
        }

        $setup = PrintSetup::first();

        if ($setup) {
            $setup->fill($data)->save();
        } else {
            $setup = PrintSetup::create($data);
        }

        return redirect()->back()->with('success', 'Print setup saved.');
    }
}
