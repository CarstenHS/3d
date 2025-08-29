$fn=50;

height=100;
radius=10;

r_hollow = (radius*0.9);

// cylinder
difference() {
    cylinder(h=height,r=radius);
    cylinder(h = height*1.1, r = radius*0.9);
}

// ring
translate([0, 0, height*0.2])
    difference() {
        cylinder(h=1,r=radius+10);
        cylinder(h = height*1.1, r = radius);
    }
    
// dripstop
//translate([0, 0, height*0.8])
//    difference() {
//        cylinder(h=1,r=radius+5);
//        cylinder(h = height*1.1, r = radius);
//    }    
    
translate([0, 0, height*0.8])
    difference() {
        // Outer sloped wall (cone, 45°)
        cylinder(h = radius+5 - radius, r1 = radius, r2 = radius+5);

        // Hollow inside
        cylinder(h = height*0.3, r = radius);
    }    