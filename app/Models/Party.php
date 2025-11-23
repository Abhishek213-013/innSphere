<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Party extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
          'user_id',
        'party_type_id',
        'head_id',
        'designation_id',
        'party_img_id',
        'file_no',
        'initial_balance',
        'party_name',
        'party_mobile',
        'party_email',

        'present_division',
        'party_present_district',///
        'party_present_ps',///
        'present_union',
        'party_present_address', ///


        'permanent_division',
        'party_permanent_district',//
        'party_permanent_ps',//
        'permanent_union',
        'party_permanent_address',//

        'created_by_id',
        'updated_by_id',
    ];
    public function image()
    {
        return $this->belongsTo(Image::class, 'party_img_id');
    }
    public function partyType()
    {
        return $this->belongsTo(PartyType::class, 'party_type_id');
    }
    public function designation()
    {
        return $this->belongsTo(Designation::class, 'designation_id');
    }


    public function fieldOfficers()
    {
        return $this->hasMany(FieldOfficer::class, 'officer_id', 'id');
    }

    public function shade()
    {
        return $this->hasMany(Shade::class, 'khamari_id', 'id');
    }

    //public function fieldOfficers()
    //{
    //    return $this->hasMany(FieldOfficer::class, 'officer_id', 'id');
    //}

    public function transactions()
    {
        return $this->hasMany(AcTransaction::class, 'transaction_for_id', 'id')
            ->where('transaction_for', 'supplier')
            ->where('status', 1); // Only active transactions
    }
    public function transactionsCustomer()
    {
        return $this->hasMany(AcTransaction::class, 'transaction_for_id', 'id')
            ->where('transaction_for', 'party')
            ->where('status', 1); // Only active transactions
    }
}
