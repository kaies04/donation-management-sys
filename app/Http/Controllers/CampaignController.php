<?php

namespace App\Http\Controllers;

use App\Models\Campaign;
use Illuminate\Http\Request;

class CampaignController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = Campaign::with(['organization', 'donations' => function($query) {
                            $query->where('status', 'confirmed');
                        }])
                        ->withSum(['donations as total_confirmed_donations' => function($query) {
                            $query->where('status', 'confirmed');
                        }], 'amount')
                        ->get();
        return response()->json($data, 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $requestdata= $request->all();

        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imageName = time() . '_' . $image->getClientOriginalName();
            $image->storeAs('public/campaign_images', $imageName);
            $requestdata['image'] = $imageName;
        }

        Campaign::create($requestdata);
        return response()->json(['message'=>'Campaign created successfully'],200);
   
    }

    /**
     * Display the specified resource.
     */
    public function show(Campaign $campaign)
    {
         return response()->json($campaign, 200);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Campaign $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Campaign $campaign)
    {
        $requestdata= $request->all();

        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $imageName = time() . '_' . $image->getClientOriginalName();
            $image->move(public_path('campaign_images'), $imageName);
            $requestdata['image'] = $imageName;
        } 
        $campaign->update($requestdata);
        return response()->json(['message'=>'Campaign updated successfully'],200);
  
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Campaign $campaign)
    {
        $campaign->delete();
        return response()->json(['message'=>'Booking deleted successfully'],200);
   
    }
}
