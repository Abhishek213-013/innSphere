<?php

namespace App\Http\Controllers;

use App\Models\EmpCurrentInfo;
use App\Models\EmpEducationInfo;
use App\Models\EmpExperienceInfo;
use App\Models\Designation;
use App\Models\Image;
use App\Models\ImageUrl;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;

class EmployeeController extends Controller
{

    public function index(Request $request)
    {
        $employee =  Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Employee')
                ->orWhere('party_type_title', 'employee')
                ->orWhere('party_type_title', 'Employe')
                ->orWhere('party_type_title', 'employe')
            ;
        })->select('id', 'party_name', 'party_mobile', 'party_email')->get();

        //$designations = Designation::select('id', 'designation_title')->get();

        //dd($designations);

        return Inertia::render('Hr/Employee', [
            'employee' => $employee,
            //'designations' => $designations,
        ]);
    }

    public function show($employee_id)
    {
        $party = Party::where('id', $employee_id)->first();
        $education = EmpEducationInfo::where('employee_id', $employee_id)->get();
        $experience = EmpExperienceInfo::where('employee_id', $employee_id)->get();
        $currentInfo = EmpCurrentInfo::with('designation')->where('employee_id', $employee_id)->first();
        $designations = Designation::select('id', 'designation_title')->get();

        return Inertia::render('Hr/EmployeeInfo', [
            'employeeId' => $employee_id,
            'party' => $party ?: null,
            'education' => $education->toArray(),
            'experiences' => $experience->toArray(),
            'currentInfo' => $currentInfo ?: null,
            'designations' => $designations,

        ]);
    }

    // Update party info
    public function updateParty(Request $request, $employee_id)
    {
        $data = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'phone' => 'nullable|string|max:20',
        ]);

        DB::table('party')->where('employee_id', $employee_id)->update($data);

        return redirect()->back()->with('success', 'Party updated successfully');
    }

    // Update education info
    public function updateEducation(Request $request, $employee_id, $education_id)
    {
        $data = $request->validate([
            'examination' => 'required|string|max:100',
            'year' => 'required|integer',
            'gpa' => 'required|numeric|min:0|max:5',
            'institution' => 'nullable|string|max:255',
            'board' => 'nullable|string|max:100',
        ]);

        DB::table('emp_education_info')
            ->where('employee_id', $employee_id)
            ->where('education_id', $education_id)
            ->update($data);

        return redirect()->back()->with('success', 'Education updated successfully');
    }

    // Update experience info
    public function updateExperience(Request $request, $employee_id, $experience_id)
    {
        $data = $request->validate([
            'company_name' => 'required|string|max:255',
            'position' => 'required|string|max:100',
            'start_date' => 'required|date',
            'end_date' => 'nullable|date|after_or_equal:start_date',
            'description' => 'nullable|string',
        ]);

        DB::table('emp_experience_info')
            ->where('employee_id', $employee_id)
            ->where('experience_id', $experience_id)
            ->update($data);

        return redirect()->back()->with('success', 'Experience updated successfully');
    }

    // Update current info
    public function updateCurrentInfo(Request $request, $employee_id)
    {
        $data = $request->validate([
            'designation_id' => 'nullable|exists:designations,designation_id',
            'sal_desig_basic' => 'required|numeric|min:0',
            'sal_desig_medical' => 'required|numeric|min:0',
            'sal_desig_house_rent' => 'required|numeric|min:0',
            'sal_desig_transport_allowance' => 'required|numeric|min:0',
            'sal_desig_dining_allowance' => 'required|numeric|min:0',
            'sal_desig_attendance_bonus' => 'required|numeric|min:0',
            'sal_desig_other_pay' => 'required|numeric|min:0',
            'sal_desig_effective_from' => 'required|date',
            'sal_desig_effective_to' => 'nullable|date|after_or_equal:sal_desig_effective_from',
            'sal_desig_note' => 'nullable|string|max:256',
            'performance_score' => 'required|numeric|min:0',
        ]);

        DB::table('emp_current_info')
            ->where('employee_id', $employee_id)
            ->update($data);

        return redirect()->back()->with('success', 'Current info updated successfully');
    }


    public function updateEmpImage(Request $request)
    {
        $request->validate([
            'party_id' => 'required',
            'image' => 'required|image|max:5120', // max 5MB
        ]);

        $imgId = null;

        if ($request->hasFile('image')) {
            $file = $request->file('image');

            // Define folder path
            $folder = 'uploads/party_images';
            $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();

            // Store the file in public storage
            $path = $file->storeAs($folder, $filename, 'public');
            $baseUrl = config('app.url');

            // Save to ImageUrl table
            $imageUrl = ImageUrl::create([
                'img_base_url' => $baseUrl,
                'img_folder_url' => 'storage/' . $folder,
            ]);

            // Save to Image table
            $image = Image::create([
                'img_url_id' => $imageUrl->id,
                'img_name' => $filename,
            ]);

            $imgId = $image->id;
        }

        // Update the party's profile image
        $party = Party::find($request->party_id);
        if ($party) {
            $party->party_img_id = $imgId;
            $party->save();
        }

        return redirect()->back()->with('success', 'Profile image updated successfully.');
    }
}
