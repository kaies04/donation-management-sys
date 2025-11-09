<?php

namespace App\Http\Controllers;

use App\Models\Donation;
use App\Models\Donor;
use Illuminate\Http\Request;

class DonationController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = Donation::with('donor','campaign')->get();
        return response()->json($data, 200);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $requestdata= $request->all();
        $doner= Donor::firstOrCreate(
            ['email' => $request->input('email')],
            ['name' => $request->input('name'), 'phone' => $request->input('phone')]
        );
        $requestdata['donor_id']=$doner->id;
        Donation::create($requestdata);
        return response()->json(['message'=>'Booking created successfully'],200);
   
    }

    /**
     * Display the specified resource.
     */
    public function show(Donation $donation)
    {
        return response()->json($donation, 200);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Donation $donation)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Donation $donation)
    {
        $donation->update($request->all());
        return response()->json(['message'=>'Donation updated successfully'],200);
   
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Donation $donation)
    {
        $donation->delete();
        return response()->json(['message'=>'Donation deleted successfully'],200);
  
    }
}
