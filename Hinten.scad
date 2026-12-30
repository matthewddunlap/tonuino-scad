module part_hinten() {
$fn = 64;

// TonUINO "Hinten" back wall / cable channel (X=[-75,80.2], Y=[-80.2,80.2], Z=[-5,150])
X0 = -75.0;
X1 =  80.2;
Y1 =  80.2;
Z0 =  -5.0;
Z1 = 150.0;

T = 5.0;            // wall & bottom plate thickness
R = 10.0;           // +X outer corner radius
CHAMF = 0.8;        // bottom edge chamfer (Z = -5.0..-4.2)

SCREW_D = 5.8;
CSINK_D = 10.0;
CSINK_H = (CSINK_D - SCREW_D) / 2; // 2.1 mm (45-deg countersink)
SCREW_POS = [[-67.0, -65.1], [-67.0, 65.1], [65.1, -65.1], [65.1, 65.1]];

// 2D footprint with sharp -X corners and R-rounded +X corners
module hinten_2d(inset = 0) {
    r_eff = R - inset;
    x_max = X1 - inset;
    y_max = Y1 - inset;
    hull() {
        translate([X0, -y_max])
            square([x_max - r_eff - X0, 2 * y_max]);
        for (sy = [-1, 1])
            translate([x_max - r_eff, sy * (y_max - r_eff)])
                circle(r = r_eff);
    }
}

module hinten_outer() {
    // 45-deg chamfered bottom band (Z = -5.0..-4.2)
    hull() {
        translate([0, 0, Z0])
            linear_extrude(height = 0.01)
                hinten_2d(CHAMF);
        translate([0, 0, Z0 + CHAMF])
            linear_extrude(height = 0.01)
                hinten_2d(0);
    }
    // Straight main body (Z = -4.2..150.0)
    translate([0, 0, Z0 + CHAMF - 0.01])
        linear_extrude(height = Z1 - (Z0 + CHAMF) + 0.01)
            hinten_2d(0);
}

difference() {
    hinten_outer();

    // Inner cavity (sharp corners, open at -X and +Z)
    translate([X0 - 0.1, -(Y1 - T), 0])
        cube([(X1 - T) - (X0 - 0.1), 2 * (Y1 - T), Z1 + 0.1]);

    // Ø24.2 mm circular cutout in +X wall for panel-mount USB port (23.8 mm threads, 29.9 mm flange)
        translate([X1 - T - 0.1, 35.0, 38.0])
            rotate([0, 90, 0])
                cylinder(h = T + 0.2, d = 24.2);

    // 4 countersunk screw holes through bottom plate (Z = -5..0)
    for (p = SCREW_POS) {
        translate([p[0], p[1], Z0 - 0.05])
            cylinder(h = CSINK_H + 0.05, d1 = CSINK_D + 0.1, d2 = SCREW_D);
        translate([p[0], p[1], Z0 - 0.1])
            cylinder(h = T + 0.2, d = SCREW_D);
    }

    // Power bank captive button hole in -Y wall (X = 42.6, Z = 91.4)
        translate([42.6, -(Y1 + 0.1), 91.4])
            rotate([-90, 0, 0])
                cylinder(h = T + 0.2, d = 8.0);
        translate([42.6, -(Y1 - T) - 2.5, 91.4])
            rotate([-90, 0, 0])
                cylinder(h = 2.6, d = 11.2);
    
}
}

part_hinten();
