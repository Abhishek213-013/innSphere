<?php

namespace App\Http\Controllers;

use App\Models\FeedReportParameter;
use App\Models\Shade;
use App\Models\Batch;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class FeedReportParameterController extends Controller
{
    public function index(Request $request)
    {
        $shadeId = $request->query('shade_id');
        $batchId = $request->query('batch_id');

        $shades = Shade::where('status', 1)->get(['id', 'shade_name']);
        $batches = $shadeId
            ? Batch::where('shade_id', $shadeId)->get(['id', 'batch_title'])
            : Batch::get(['id', 'batch_title']);

        $parameters = $batchId
            ? FeedReportParameter::where('batch_id', $batchId)
                ->where('status', 1)
                ->orderBy('feed_param_age')
                ->get(['id', 'batch_id', 'feed_param_age', 'feed_param_standard_feed', 'feed_param_standard_weight', 'feed_param_work_schedule', 'created_at', 'status'])
            : [];

        return Inertia::render('DailyReport/FeedParameterList', [
            'shades' => $shades,
            'batches' => $batches,
            'parameters' => $parameters,
        ]);
    }

    public function batches(Request $request)
    {
        $request->validate(['shade_id' => 'required|integer']);
        $batches = Batch::where('shade_id', $request->shade_id)
            ->where('status', 1)
            ->get(['id', 'batch_title']);
        return Inertia::render('DailyReport/FeedParameterList', [
            'shades' => Shade::where('status', 1)->get(['id', 'shade_name']),
            'batches' => $batches,
            'parameters' => [],
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'batch_id' => 'required|integer',
            'feed_param_age' => 'required|integer|min:1',
            'feed_param_standard_feed' => 'required|numeric|min:0',
            'feed_param_standard_weight' => 'required|numeric|min:0',
            'feed_param_work_schedule' => 'nullable|string|max:512',
            'id' => 'nullable|integer',
        ]);

        $userId = Auth::id();
        $existing = FeedReportParameter::where('batch_id', $data['batch_id'])
            ->where('feed_param_age', $data['feed_param_age'])
            ->first();

        if ($existing) {
            $existing->update([
                'feed_param_standard_feed' => $data['feed_param_standard_feed'],
                'feed_param_standard_weight' => $data['feed_param_standard_weight'],
                'feed_param_work_schedule' => $data['feed_param_work_schedule'],
                'updated_by' => $userId,
            ]);
        } else {
            FeedReportParameter::create([
                'batch_id' => $data['batch_id'],
                'feed_param_age' => $data['feed_param_age'],
                'feed_param_standard_feed' => $data['feed_param_standard_feed'],
                'feed_param_standard_weight' => $data['feed_param_standard_weight'],
                'feed_param_work_schedule' => $data['feed_param_work_schedule'],
                'created_by' => $userId,
                'updated_by' => $userId,
                'status' => 1,
            ]);
        }

        return redirect()->back()->with('success', 'Parameter saved successfully');
    }

    public function bulkStore(Request $request)
    {
        $data = $request->validate([
            'batch_ids' => 'required|array',
            'batch_ids.*' => 'integer',
            'parameters' => 'required|array',
            'parameters.*.id' => 'nullable|integer',
            'parameters.*.feed_param_age' => 'required|integer|min:1',
            'parameters.*.feed_param_standard_feed' => 'required|numeric|min:0',
            'parameters.*.feed_param_standard_weight' => 'required|numeric|min:0',
            'parameters.*.feed_param_work_schedule' => 'nullable|string|max:512',
        ]);

        $userId = Auth::id();

        foreach ($data['batch_ids'] as $batchId) {
            foreach ($data['parameters'] as $param) {
                $existing = FeedReportParameter::where('batch_id', $batchId)
                    ->where('feed_param_age', $param['feed_param_age'])
                    ->first();

                if ($existing) {
                    $existing->update([
                        'feed_param_standard_feed' => $param['feed_param_standard_feed'],
                        'feed_param_standard_weight' => $param['feed_param_standard_weight'],
                        'feed_param_work_schedule' => $param['feed_param_work_schedule'],
                        'updated_by' => $userId,
                    ]);
                } else {
                    FeedReportParameter::create([
                        'batch_id' => $batchId,
                        'feed_param_age' => $param['feed_param_age'],
                        'feed_param_standard_feed' => $param['feed_param_standard_feed'],
                        'feed_param_standard_weight' => $param['feed_param_standard_weight'],
                        'feed_param_work_schedule' => $param['feed_param_work_schedule'],
                        'created_by' => $userId,
                        'updated_by' => $userId,
                        'status' => 1,
                    ]);
                }
            }
        }

        return redirect()->back()->with('success', 'Parameters saved successfully');
    }
}
