use <threads-scad/threads.scad>
use <scad-utils/transformations.scad>
use <scad-utils/linalg.scad>
use <IoP-satellite/OpenSCAD bottle threads/thread_profile.scad>
$fn=360;
union(){
    cylinder(h = 5, r = 10);
intersection() {
ScrewThread(
    outer_diam = 13,
    height = 20,
    tooth_angle=45,
    pitch=3
    );
cylinder(h = 20, d = 12.5);
}
translate([0,25,0])
ScrewHole(outer_diam = 13, height = 10, tooth_angle=45, pitch=3){cylinder(h=10,d=20);};
}
// linear_extrude(height = 20) 
// polygon([
//     [0,0], 
//     [10,0], 
//     [10,10]
//     ]);

// MetricNut(diameter = 10, length = 20);