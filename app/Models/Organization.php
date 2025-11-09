<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Organization extends Model
{
    use HasFactory;
    

    protected $fillable = [
        'name',
        'tax_id',
        'address',
    ];

    public function campaigns()
    {
        return $this->hasMany(Campaign::class, 'org_id');
    }
}
