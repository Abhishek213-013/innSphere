<?php

namespace App\Http\Controllers;

use App\Models\EmpCurrentInfo;
use App\Models\EmpEducationInfo;
use App\Models\EmpExperienceInfo;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;

class EmpCurrentInfoController extends Controller
{
    public function updateOrCreate(Request $request, $id)
    {
        //return response()->json($request->all());
        EmpCurrentInfo::updateOrCreate(
            ['employee_id' => $id],
            $request->only([
                'designation_id',
                'sal_desig_basic',
                'sal_desig_medical',
                'sal_desig_house_rent',
                'sal_desig_transport_allowance',
                'sal_desig_dining_allowance',
                'sal_desig_attendance_bonus',
                'sal_desig_other_pay',
                'sal_desig_effective_from',
                'sal_desig_effective_to',
                'sal_desig_note',
                'performance_score'
            ])
        );

        return back()->with('success', 'Employee current info saved successfully');
    }
}
