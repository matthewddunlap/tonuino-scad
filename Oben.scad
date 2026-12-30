module part_oben() {
$fn = 64;

// TonUINO "Oben" top lid (Z = 150..160)
X_MIN = -75.0;
X_MAX =  80.2;
Y_MAX =  80.2;
Z_BOT = 150.0;
THICK =  10.0;
EDGE_R = 10.0;

SCREW_D = 4.5;
SCREW_DEPTH = 5.5;
SCREW_POS = [
    [-65.0, -40.0], [-65.0, 40.0],
    [-21.8,  49.45], [ 47.2, 49.45],
    [ 65.0, -40.0], [ 65.0, 40.0]
];

BTN_POS = [
    [-40.0, -30.0], [-40.0, 0.0], [-40.0, 30.0],
    [ 35.0, -15.0], [ 35.0, 15.0]
];

module oben_outer() {
    XC = X_MAX - EDGE_R;
    YC = Y_MAX - EDGE_R;
    intersection() {
        hull() {
            // Flat top core up to Z = 160
            translate([X_MIN - EDGE_R, -YC, Z_BOT])
                cube([XC - (X_MIN - EDGE_R), 2 * YC, THICK]);
            // Top-Y edges and +X corners with R = 10 mm
            for (sy = [-1, 1]) {
                translate([X_MIN - EDGE_R, sy * YC, Z_BOT])
                    rotate([0, 90, 0])
                    cylinder(h = XC - (X_MIN - EDGE_R), r = EDGE_R);
                translate([XC, sy * YC, Z_BOT])
                    sphere(r = EDGE_R);
            }
        }
        translate([X_MIN, -Y_MAX, Z_BOT])
            cube([X_MAX - X_MIN, 2 * Y_MAX, THICK]);
    }
}

module button_cutout() {
    // 2.0 mm straight bore (d=24.0) for snug 23.7 mm barrel fit,
    // 45-deg flare (d=24.0 -> 29.0 over 2.5 mm) so 26.75 mm tabs snap open at 2.2-3.2 mm,
    // then straight d=29.0 clearance pocket down to Z=150 (prints with NO supports).
    translate([0, 0, Z_BOT - 0.1])
        cylinder(h = 5.6, d = 29.0);
    translate([0, 0, Z_BOT + 5.5])
        cylinder(h = 2.5, d1 = 29.0, d2 = 24.0);
    translate([0, 0, Z_BOT + 7.99])
        cylinder(h = THICK - 7.99 + 0.1, d = 24.0);
}

difference() {
    oben_outer();

    // 6 blind screw holes from bottom (Z = 150..155)
    for (p = SCREW_POS)
        translate([p[0], p[1], Z_BOT - 0.1])
            cylinder(h = SCREW_DEPTH + 0.1, d = SCREW_D);

    // 5 arcade button holes
    for (p = BTN_POS)
        translate([p[0], p[1], 0])
            button_cutout();

    // Thin slot (X=[-14.8, 40.2], Y=[50.2, 52.2])
    translate([-14.8, 50.2, Z_BOT - 0.1])
        cube([55.0, 2.0, THICK + 0.2]);
}
}

part_oben();
