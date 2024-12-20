use <PolyGear/PolyGear.scad>
use <threads-scad/threads.scad>

/* [Display Options] */
// Part
Part = 0; // [0:big gear, 1:small gear, 2:coupling, 3:bushing, 4:nut, 5:bolt, 6:large gear]
// Bolt Length [mm]
Bolt_length = 25;//[5:1:100]

/* [Hidden] */

n1=12;
n2=36;
n3=n1*5;
nominal_distance = 31;
d_holes = 13;
$fn=360;
// $fs=0.1;
d_norm = (n1+n2) / 2;
distance = 2 * nominal_distance;
gear_module=distance/d_norm*.99;
echo(gear_module);

screw_thread_pitch = 3;
screw_thread_diameter = 13;
screw_outer_diameter = 12.5;
screw_thread_tooth_angle = 45;
screw_chamfer = 1.5;
nut_inner_diameter = 11;
// rotate([0,0,180/n1+$t*360/n1])spur_gear(n=n1,z=10,m=gear_module,$fn=$fn);
// translate([62,0,0]){
//     rotate([0,0,-$t*360/n2])spur_gear(n=n2,z=10,m=gear_module,$fn=$fn);
// }
// translate([-31,0,0])rotate([0,0,-$t*360/n1])spur_gear(n=n1,z=10,m=gear_module,$fn=$fn);
// import("./Thinig/Files/yellow_90x90_plate_repaired.stl");

echo($t);

module bolt(l){
    union() {
        translate(v = [0,0,6.5]) {
            intersection_for (ii=[1:3]){
                rotate([0,0,ii*120]){
                    cube([40,20,13],center=true);
                }
            }
        }
        translate(v = [0,0,13]) {
            intersection() {
                ScrewThread(
                    outer_diam = screw_thread_diameter,
                    height = l,
                    tooth_angle=screw_thread_tooth_angle,
                    pitch=screw_thread_pitch
                    );
                union(){
                    cylinder(h = l-screw_chamfer, d = screw_outer_diameter);
                    translate([0,0,l-screw_chamfer]){
                        cylinder(h=screw_chamfer,d1=screw_outer_diameter, d2=screw_outer_diameter-screw_chamfer*2);
                    }

                }
                cube([30, 9.5, l*2], center=true);
            }
        }
    }
};

module ThreadHole(height=10) {
    tolerance=0.4;
    extra_height = 0.001 * height;
    union() {
        translate([0, 0, -height/2]){
            ScrewThread(1.01*screw_thread_diameter + 1.25*tolerance, height + extra_height,
                screw_thread_pitch, screw_thread_tooth_angle, tolerance);
            }
        cylinder(height + extra_height ,d=nut_inner_diameter,center=true);
        for (i=[0,180]){
            rotate([i,0,0]) {
                translate([0,0,height/2-screw_chamfer]){
                    cylinder(h = screw_chamfer+extra_height/2, d1=screw_thread_diameter-screw_chamfer*2, d2 = screw_thread_diameter + extra_height);
                }
            }
        };

    }
}

module nut(height=10,width=20){
    difference() {
        intersection_for (ii=[1:3]){
            rotate([0,0,ii*120]){
                cube([2*width,width,height],center=true);
            }
        };
        ThreadHole(height=height);
    }
}

module bushing(){
    difference() {
        union(){
            cylinder(3.5,d=21);
            cylinder(15,d=17.5);
        }
        cylinder(h = 15, d = 13.2);
    }
};

module coupling(){
    spike_outer_diameter=21;
    spike_inner_diameter = spike_outer_diameter * .5;
    width = (spike_outer_diameter-spike_inner_diameter) / 2 / cos(30);
    n=3;
    d0 = 21;
    h0 = 3.5;
    d1 = 17.5;
    h1 = 15;
    chamfer_spikes = 1;
    difference() {
        union(){
            cylinder(h0,d=d0);
            cylinder(h1,d=d1);
            intersection() {
                for (ii=[1:n]){
                    rotate([0,0, ii * 360 / n]){
                        linear_extrude(height=15){
                            polygon(points = [
                                [0,spike_outer_diameter/2],
                                [width/2,spike_inner_diameter/2],
                                [-width/2,spike_inner_diameter/2]
                            ]);
                        };
                    };
                };
                union(){
                    cylinder(h1-chamfer_spikes,d=d0);
                    translate([0,0,h1-chamfer_spikes]){
                        cylinder(chamfer_spikes,d1=d0, d2=d1);
                    }
                }
            };
        };
        intersection() {
            cylinder(h = 15, d = 13.2);
            cube([20,10,30], center=true);
        };

    }

}


module cutout(n=6,cutout_diameter=18.5,spike_outer_diameter=22,h=20){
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
        spur_gear(n=n1,z=10,m=gear_module,$fn=2*$fn);
        cutout();
    }
};
module big_gear(height=10){
    difference(){
        spur_gear(n=n2,z=height,m=gear_module,$fn=2*$fn);
        cutout();
        for (n = [1:4]){
            rotate([0,0,45+n*90])translate([nominal_distance/2*2^.5,0,0])cylinder(d=d_holes,h=20,center=true);
        };
        for (sgn = [-1,1]){
            translate([0,sgn*nominal_distance,0])cylinder(d=d_holes,h=20,center=true);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance,sgn*nominal_distance/2,0])cylinder(d=d_holes,h=20,center=true);

            };
        };
        for (sgn = [-1,1]){
            translate([sgn*nominal_distance,0,0])ThreadHole(height=height);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance/2,sgn*nominal_distance,0])ThreadHole(height=height);

            };
        };
    };
};
module large_gear(height=10){
    difference(){
        spur_gear(n=n3,z=height,m=gear_module,$fn=2*$fn);
        cutout();
        for (n = [1:4]){
            rotate([0,0,45+n*90])translate([nominal_distance/2*2^.5,0,0])cylinder(d=d_holes,h=20,center=true);
        };
        for (sgn = [-1,1]){
            translate([0,sgn*nominal_distance,0])cylinder(d=d_holes,h=20,center=true);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance,sgn*nominal_distance/2,0])cylinder(d=d_holes,h=20,center=true);

            };
        };
        for (sgn = [-1,1]){
            translate([sgn*nominal_distance,0,0])ThreadHole(height=height);
            for (sgn2 = [-1,1]){
            translate([sgn2*nominal_distance/2,sgn*nominal_distance,0])ThreadHole(height=height);

            };
        };
    };
};
if (Part==0){
    big_gear();
}else{
if (Part==1){
    small_gear();
}else{
if (Part==2){
    coupling();
}else{
if (Part==3){
    bushing();
}else{
if (Part==4){
    nut();
}else{
if (Part==5){
bolt(l = Bolt_length);
}else{
if (Part==6){
large_gear();
}else{
}}}}}}}