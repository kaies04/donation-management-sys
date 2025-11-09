<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Donation extends Model
{
    use HasFactory;
     protected $fillable = [
        'campaign_id',
        'donor_id',
        'amount',
        'currency',
        'method',
        'transaction_id',
        'status',
        'payment_meta',
        'receipt_id',
    ];

    protected $casts = [
        'payment_meta' => 'array',
    ];

    public function campaign()
    {
        return $this->belongsTo(Campaign::class);
    }

    public function donor()
    {
        return $this->belongsTo(Donor::class);
    }
}
