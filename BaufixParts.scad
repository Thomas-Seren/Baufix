use <PolyGear/PolyGear.scad>
n1=12;
n2=36;
nominal_distance = 31;
da_bolt = 12;
$fn=360;
// $fs=0.1;
d_norm = (n1+n2) / 2;
distance = 2 * nominal_distance;
gear_module=distance/d_norm*.99;
echo(gear_module)

// rotate([0,0,180/n1+$t*360/n1])spur_gear(n=n1,z=10,m=gear_module,$fn=$fn);
// translate([62,0,0]){
//     rotate([0,0,-$t*360/n2])spur_gear(n=n2,z=10,m=gear_module,$fn=$fn);
// }
// translate([-31,0,0])rotate([0,0,-$t*360/n1])spur_gear(n=n1,z=10,m=gear_module,$fn=$fn);
// import("./Thinig/Files/yellow_90x90_plate_repaired.stl");

echo($t);

module cutout(n=3,cutout_diameter=18,spike_outer_diameter=22,h=20){
    spike_inner_diameter = cutout_diameter * .5;
    width = (spike_outer_diameter-spike_inner_diameter) / 2 / cos(30);
    union(){
        cylinder(d=cutout_diameter,h=h,center=true);
        for (ii=[1:n]){
            rotate([0,0, ii * 360 / n]){
                linear_extrude(height=h,center=true){
                    polygon(points = [
                        [0,spike_outer_diameter/2],
                        [width/2,spike_inner_diameter/2],
                        [-width/2,spike_inner_diameter/2]
                    ]);
                };
            };
        };
    };
};

module small_gear(){
    difference(){
        spur_gear(n=n1,z=10,m=gear_module,$fn=$fn);
        cutout();
    }
};
module big_gear(){
    difference(){
        spur_gear(n=n2,z=10,m=gear_module,$fn=$fn);
        cutout(n=3);
        for (n = [1:4]){
            rotate([0,0,45+n*90])translate([nominal_distance/2*2^.5,0,0])cylinder(d=da_bolt,h=20,center=true);
        };
        for (sgn = [-1,1]){
            translate([0,sgn*nominal_distance,0])cylinder(d=da_bolt,h=20,center=true);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance,sgn*nominal_distance/2,0])cylinder(d=da_bolt,h=20,center=true);

            };
        };
        for (sgn = [-1,1]){
            translate([sgn*nominal_distance,0,0])cylinder(d=8,h=20,center=true);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance/2,sgn*nominal_distance,0])cylinder(d=8,h=20,center=true);

            };
        };
    };
};

big_gear();