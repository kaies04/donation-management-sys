<?php

namespace App\Http\Controllers;

use App\Models\Donor;
use Illuminate\Http\Request;

class DonorController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
         $data = Donor::get();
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
        Donor::create($requestdata);
        return response()->json(['message'=>'Donor created successfully'],200);
    
    }

    /**
     * Display the specified resource.
     */
    public function show(Donor $donor)
    {
         return response()->json($donor, 200);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Donor $donor)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Donor $donor)
    {
         $donor->update($request->all());
        return response()->json(['message'=>'Donor updated successfully'],200);
  
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Donor $donor)
    {
          $donor->delete();
        return response()->json(['message'=>'Donor deleted successfully'],200);
   
    }
}
