<?php

namespace App\Http\Controllers;

use App\Models\FeedReport;
use App\Models\FeedReportParameter;
use App\Models\Shade;
use App\Models\Batch;
use App\Models\FieldOfficer;
use App\Models\Party;
use App\Models\ShadeStore;
use App\Models\ShadeStoreLog;
use App\Models\Store;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;
use Illuminate\Support\Facades\Validator;

class FeedReportController extends Controller
{

    public function index(Request $request)
    {
        $batchId = $request->query('batch_id');
        $duration = Batch::where('id', $batchId)->value('batch_duration');
        $shades = Shade::where('status', 1)->get(['id', 'shade_name']);
        $batches = Batch::where('status', 1)->get(['id', 'batch_title', 'shade_id']);
        $store = [];
        $feedStock = [];
        if ($batchId) {
            $store = ShadeStoreLog::where('batch_id', $batchId)
                ->whereHas('product', function ($q) {
                    $q->whereRaw('LOWER(product_name) LIKE ?', ['%chicks%']);
                })
                ->sum('shade_store_log_in_quantity');
        }

        if ($batchId) {
            $feedStock = ShadeStore::where('batch_id', $batchId)
                ->whereHas('product.productType', function ($q) {
                    $q->whereRaw('LOWER(product_category_name) LIKE ?', ['%feed%']);
                })
                ->select('id', 'product_id', 'shade_stock_quantity')
                ->with(['product:id,product_name'])
                ->get();
        }
        // dd($feedStock);
        // Fetch field officers with flattened party_name
        //$fieldOfficers = FieldOfficer::where('status', 1)
        //    ->with(['officer' => function ($query) {
        //        $query->select('id', 'party_name');
        //    }])
        //    ->with(['product:id,product_name'])
        //    ->get(['id', 'officer_id'])
        //    ->map(function ($fieldOfficer) {
        //        return [
        //            'id' => $fieldOfficer->id,
        //            'officer_id' => $fieldOfficer->officer_id,
        //            'party_name' => $fieldOfficer->officer ? $fieldOfficer->officer->party_name : 'N/A',
        //        ];
        //    });
        $fieldOfficers =Party::whereHas('partyType', function ($query) {
            $query->whereRaw("LOWER(party_type_title) IN (?, ?)", ['employe', 'khamari']);
        })
            //->with(['fieldOfficers','shade']) // ✅ now it exists
            ->get();

        $parameters = [];
        $reports = [];
        if ($batchId) {
            // Fetch FeedReportParameter data
            $parameters = FeedReportParameter::where('batch_id', $batchId)
                ->where('status', 1)
                ->orderBy('feed_param_age')
                ->get([
                    'id',
                    'feed_param_age',
                    'feed_param_standard_feed',
                    'feed_param_standard_weight',
                    'feed_param_work_schedule'
                ])

                ->toArray();

            // Fetch FeedReport data for the batch
            $reports = FeedReport::where('batch_id', $batchId)
                ->where('status', 1)
                ->get([
                    'id as feed_report_id',
                    'feed_parameter_id',
                    'feed_report_consume',
                    'feed_report_consume_actual',
                    'feed_report_weight_actual',
                    'feed_report_deth_count',
                    'field_officer_id',
                    'feed_report_time'
                ])
                ->keyBy('feed_parameter_id')
                ->toArray();

            // Merge FeedReport data into parameters
            $parameters = array_map(function ($param) use ($reports) {
                $report = $reports[$param['id']] ?? [];
                return array_merge($param, [
                    'feed_report_id' => $report['feed_report_id'] ?? null,
                    'feed_report_consume' => $report['feed_report_consume'] ?? null,
                    'feed_report_consume_actual' => $report['feed_report_consume_actual'] ?? null,
                    'feed_report_weight_actual' => $report['feed_report_weight_actual'] ?? null,
                    'feed_report_deth_count' => $report['feed_report_deth_count'] ?? null,
                    'field_officer_id' => $report['field_officer_id'] ?? null,
                    'feed_report_time' => $report['feed_report_time'] ?? null,
                ]);
            }, $parameters);
        }

        return Inertia::render('DailyReport/FeedReportCollection', [
            'shades' => $shades,
            'batches' => $batches,
            'store' => $store,
            'feedStock' => $feedStock,
            'duration' => $duration,
            'fieldOfficers' => $fieldOfficers,
            'parameters' => $parameters,
            'reports' => $reports,
        ]);
    }

    public function store(Request $request)
    {

        //return response()->json($request->all());

        $validator = Validator::make($request->all(), [
            //'batch_id' => 'required',
            'field_officer_id' => 'required',
            //'product_id' => 'required',
            'feed_parameter_id' => 'required',
            'feed_report_consume' => 'required|numeric|min:0',
            'feed_report_consume_actual' => 'required|numeric|min:0',
            'feed_report_weight_actual' => 'required|numeric|min:0',
            'feed_report_deth_count' => 'required|integer|min:0',
            'feed_report_time' => 'required|date',
            'feed_report_id' => 'nullable',
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $data = [
            'batch_id' => $request->batch_id,
            'field_officer_id' => $request->field_officer_id,
            //'product_id' => $request->product_id,
            'feed_parameter_id' => $request->feed_parameter_id,
            'feed_report_consume' => $request->feed_report_consume,
            'feed_report_consume_actual' => $request->feed_report_consume_actual,
            'feed_report_weight_actual' => $request->feed_report_weight_actual,
            'feed_report_deth_count' => $request->feed_report_deth_count,
            'feed_report_time' => $request->feed_report_time,
            'updated_by' => Auth::id(),
            'status' => 1,
        ];

        $shadeStore = ShadeStore::with('product')
            ->where('batch_id', $request->batch_id)
            ->whereHas('product', function ($query) {
                //$query->where('product_name', 'like', '%chicks%');
                $query->whereRaw('LOWER(product_name) LIKE ?', ['%chick%']);
            })
            ->first();


        $shadeStoreFeed = ShadeStore::with('product')
            ->where('batch_id', $request->batch_id)
            ->where('product_id', $request->product_id)
            ->first();




        if ($request->feed_report_id) {
            $report = FeedReport::where('id', $request->feed_report_id)->first();
            if ($request->feed_report_deth_count !=  $report->feed_report_deth_count) {

                $shadeStoreLog = ShadeStoreLog::where('batch_id', $request->batch_id)
                    ->where('shade_store_log_reference', 'death')
                    ->where('store_log_reference_id', $request->feed_report_id)
                    ->first();
                if (!$shadeStoreLog) {
                    ShadeStoreLog::create([
                        'shade_id' => $shadeStore->shade_id,
                        'batch_id' => $request->batch_id,
                        'product_id' => $shadeStore->product_id,
                        'shade_store_log_reference' => 'death',
                        'store_log_reference_id' => $report->id,
                        'shade_store_log_in_quantity' => 0,
                        'shade_store_log_out_quantity' => $request->feed_report_deth_count,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1
                    ]);
                    $shadeStore->shade_stock_quantity = $shadeStore->shade_stock_quantity - $request->feed_report_deth_count;
                } else {
                    $prevValue = $shadeStoreLog->shade_store_log_out_quantity;
                    if ($prevValue > 0 && $prevValue > $request->feed_report_deth_count) {
                        $shadeStore->shade_stock_quantity = $shadeStore->shade_stock_quantity + ($prevValue - $request->feed_report_deth_count);
                    } else {
                        $shadeStore->shade_stock_quantity = $shadeStore->shade_stock_quantity - ($request->feed_report_deth_count - $prevValue);
                    }

                    $shadeStoreLog->shade_store_log_out_quantity = $request->feed_report_deth_count;
                }

                $shadeStore->save();
                $shadeStoreLog->save();
            }

            if ($request->feed_report_consume_actual > 0 &&  $report->feed_report_consume_actual > 0 && $request->feed_report_consume_actual !=  $report->feed_report_consume_actual) {

                $shadeStoreLog = ShadeStoreLog::where('batch_id', $request->batch_id)
                    ->where('shade_store_log_reference', 'consume')
                    ->where('store_log_reference_id', $request->feed_report_id)
                    ->first();
                if (!$shadeStoreLog) {
                    ShadeStoreLog::create([
                        'shade_id' => $shadeStoreFeed->shade_id,
                        'batch_id' => $request->batch_id,
                        'product_id' => $shadeStoreFeed->product_id,
                        'shade_store_log_reference' => 'consume',
                        'store_log_reference_id' => $report->id,
                        'shade_store_log_in_quantity' => 0,
                        'shade_store_log_out_quantity' => $request->actual_consume_weight_kg,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1
                    ]);
                    $shadeStoreFeed->shade_stock_quantity = $shadeStoreFeed->shade_stock_quantity - $request->actual_consume_weight_kg;
                } else {
                    $prevValue = $shadeStoreLog->shade_store_log_out_quantity;
                    if ($prevValue > 0 && $prevValue > $request->actual_consume_weight_kg) {
                        $shadeStoreFeed->shade_stock_quantity = $shadeStoreFeed->shade_stock_quantity + ($prevValue - $request->actual_consume_weight_kg);
                    } else {
                        $shadeStoreFeed->shade_stock_quantity = $shadeStoreFeed->shade_stock_quantity - ($request->actual_consume_weight_kg - $prevValue);
                    }

                    $shadeStoreLog->shade_store_log_out_quantity = $request->actual_consume_weight_kg;
                }

                $shadeStoreFeed->save();
                $shadeStoreLog->save();
            }

            FeedReport::where('id', $request->feed_report_id)->update($data);
        } else {
            $data['created_by'] = Auth::id();
            $feed = FeedReport::create($data);

            if ($request->feed_report_deth_count > 0 && $feed) {
                ShadeStoreLog::create([
                    'shade_id' => $shadeStore->shade_id,
                    'batch_id' => $request->batch_id,
                    'product_id' => $shadeStore->product_id,
                    'shade_store_log_reference' => 'death',
                    'store_log_reference_id' => $feed->id,
                    'shade_store_log_in_quantity' => 0,
                    'shade_store_log_out_quantity' => $request->feed_report_deth_count,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1
                ]);
                $shadeStore->shade_stock_quantity -= $request->feed_report_deth_count;
                $shadeStore->save();
            }

            if ($request->feed_report_consume_actual > 0 && $feed) {
                ShadeStoreLog::create([
                    'shade_id' => $shadeStoreFeed->shade_id,
                    'batch_id' => $request->batch_id,
                    'product_id' => $shadeStoreFeed->product_id,
                    'shade_store_log_reference' => 'consume',
                    'store_log_reference_id' => $feed->id,
                    'shade_store_log_in_quantity' => 0,
                    'shade_store_log_out_quantity' => $request->actual_consume_weight_kg,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1
                ]);
                $shadeStoreFeed->shade_stock_quantity -= $request->actual_consume_weight_kg;
                $shadeStoreFeed->save();
            }
        }


        return redirect()->back()->with('success', 'Expense voucher payment created successfully.');
    }

    public function combineReport(Request $request)
    {
        $batchId = $request->query('batch_id');

        $shades = Shade::where('status', 1)->get(['id', 'shade_name']);
        $batches = Batch::where('status', 1)->get(['id', 'batch_title', 'shade_id']);

        // Fetch field officers with flattened party_name
        $fieldOfficers = FieldOfficer::where('status', 1)
            ->with(['officer' => function ($query) {
                $query->select('id', 'party_name');
            }])
            ->get(['id', 'officer_id'])
            ->map(function ($fieldOfficer) {
                return [
                    'id' => $fieldOfficer->id,
                    'officer_id' => $fieldOfficer->officer_id,
                    'party_name' => $fieldOfficer->officer ? $fieldOfficer->officer->party_name : 'N/A',
                ];
            });

        $parameters = [];
        $reports = [];
        if ($batchId) {
            // Fetch FeedReportParameter data
            $parameters = FeedReportParameter::where('batch_id', $batchId)
                ->where('status', 1)
                ->orderBy('feed_param_age')
                ->get([
                    'id',
                    'feed_param_age',
                    'feed_param_standard_feed',
                    'feed_param_standard_weight',
                    'feed_param_work_schedule'
                ])
                ->toArray();

            // Fetch FeedReport data for the batch
            $reports = FeedReport::where('batch_id', $batchId)
                ->where('status', 1)
                ->get([
                    'id as feed_report_id',
                    'feed_parameter_id',
                    'feed_report_consume',
                    'feed_report_consume_actual',
                    'feed_report_weight_actual',
                    'feed_report_deth_count',
                    'field_officer_id',
                    'feed_report_time'
                ])
                ->keyBy('feed_parameter_id')
                ->toArray();

            // Merge FeedReport data into parameters
            $parameters = array_map(function ($param) use ($reports) {
                $report = $reports[$param['id']] ?? [];
                return array_merge($param, [
                    'feed_report_id' => $report['feed_report_id'] ?? null,
                    'feed_report_consume' => $report['feed_report_consume'] ?? null,
                    'feed_report_consume_actual' => $report['feed_report_consume_actual'] ?? null,
                    'feed_report_weight_actual' => $report['feed_report_weight_actual'] ?? null,
                    'feed_report_deth_count' => $report['feed_report_deth_count'] ?? null,
                    'field_officer_id' => $report['field_officer_id'] ?? null,
                    'feed_report_time' => $report['feed_report_time'] ?? null,
                ]);
            }, $parameters);
        }

        return Inertia::render('DailyReport/FeedReport', [
            'shades' => $shades,
            'batches' => $batches,
            'fieldOfficers' => $fieldOfficers,
            'parameters' => $parameters,
            'reports' => $reports,
        ]);
    }
}
