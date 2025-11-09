<?php

namespace App\Http\Controllers;

use App\Models\Organization;
use Illuminate\Http\Request;

class OrganizationController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
         $data = Organization::get();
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
        Organization::create($requestdata);
        return response()->json(['message'=>'Organization created successfully'],200);
   
    }

    /**
     * Display the specified resource.
     */
    public function show(Organization $organization)
    {
        return response()->json($organization, 200);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Organization $organization)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Organization $organization)
    {
        $organization->update($request->all());
        return response()->json(['message'=>'Organization updated successfully'],200);
   
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Organization $organization)
    {
         $organization->delete();
        return response()->json(['message'=>'Organization deleted successfully'],200);
   
    }
}
