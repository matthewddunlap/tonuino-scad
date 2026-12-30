module part_korpus() {
$fn = 64;

// TonUINO "Korpus" main frame (X=[-75,75], Y=[-75,75], Z=[0,145])
OUTER_W   = 150.0;
HALF_W    = OUTER_W / 2;   // 75.0
BASE_H    = 5.0;
TOTAL_H   = 145.0;
BASE_HOLE_D = 100.0;

PILLAR_Y  = 20.0;
PILLAR_XM = 16.0;          // -X pillars (X = -75..-59)
PILLAR_XP = 20.0;          // +X pillars (X =  55..75)

INSERT_D     = 4.5;        // M3 brass heat-set insert hole diameter
INSERT_DEPTH = 5.5;        // M3 brass heat-set insert hole depth
THRU_D       = 3.4;        // M3 clearance through-hole (for Vorn)

difference() {
    union() {
        // Base plate (Z = 0..5)
        translate([-HALF_W, -HALF_W, 0])
            cube([OUTER_W, OUTER_W, BASE_H]);

        // 4 corner pillars (Z = 0..145)
        for (sy = [-1, 1]) {
            y0 = (sy < 0) ? -HALF_W : HALF_W - PILLAR_Y;
            // -X pillar (16x20)
            translate([-HALF_W, y0, 0])
                cube([PILLAR_XM, PILLAR_Y, TOTAL_H]);
            // +X pillar (20x20)
            translate([HALF_W - PILLAR_XP, y0, 0])
                cube([PILLAR_XP, PILLAR_Y, TOTAL_H]);
        }
    }

    // Center Ø100mm base cutout
    translate([0, 0, -0.1])
        cylinder(h = BASE_H + 0.2, d = BASE_HOLE_D);

    // 4 vertical M3 insert holes: 5.5mm deep from bottom (Z=0..5.5) and from top (Z=139.5..145)
    color("Red")
    for (p = [[-67.0, -65.0], [-67.0, 65.0], [65.0, -65.0], [65.0, 65.0]]) {
        translate([p[0], p[1], -0.1])
            cylinder(h = INSERT_DEPTH + 0.1, d = INSERT_D);
        translate([p[0], p[1], TOTAL_H - INSERT_DEPTH])
            cylinder(h = INSERT_DEPTH + 0.1, d = INSERT_D);
    }

    // 4 horizontal M3 through-holes through -X pillars (for Vorn)
    color("Lime")
    for (py = [-65.0, 65.0], pz = [25.0, 125.0])
        translate([-HALF_W - 0.1, py, pz])
            rotate([0, 90, 0])
            cylinder(h = PILLAR_XM + 0.2, d = THRU_D);
}
}

part_korpus();
