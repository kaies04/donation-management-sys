<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Campaign extends Model
{
    use HasFactory;
    protected $fillable = [
        'org_id',
        'title',
        'goal_amount',
        'start_date',
        'end_date',
        'status',
        'image',
        'description'
    ];

    public function organization()
    {
        return $this->belongsTo(Organization::class, 'org_id');
    }

    public function donations()
    {
        return $this->hasMany(Donation::class, 'campaign_id');
    }

    public function getImageAttribute($value)
    {
        return $value ? asset('campaign_images/' . $value) : null;
    }  

}
