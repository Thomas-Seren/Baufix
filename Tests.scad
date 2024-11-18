use <threads-scad/threads.scad>
use <scad-utils/transformations.scad>
use <scad-utils/linalg.scad>
use <IoP-satellite/OpenSCAD bottle threads/thread_profile.scad>
// ScrewThread(
//     outer_diam = 15,
//     height = 10,
//     tooth_height=0,
//     tooth_angle=30,
//     tip_min_fract=1,
//     tip_height=3,
//     pitch=3.6
//     );
// linear_extrude(height = 20) 
// polygon([
//     [0,0], 
//     [10,0], 
//     [10,10]
//     ]);

MetricNut(diameter = 10, length = 20);