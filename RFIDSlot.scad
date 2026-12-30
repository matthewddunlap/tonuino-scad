module part_rfidslot() {
$fn = 64;
CX = 12.7;          // center X
CY = 49.45;         // center Y

BODY_W = 59.0;      // X = -16.8..42.2
BODY_D =  9.5;      // Y = 44.7..54.2
Z_BOT  = 83.0;
Z_TOP  = 150.0;

SLOT_W = 55.0;      // X = -14.8..40.2
SLOT_Y0 = 50.2;
SLOT_D  = 2.0;      // Y = 50.2..52.2
SLOT_Z0 = 85.0;

FLANGE_W = 81.0;    // X = -27.8..53.2
FLANGE_D = 19.5;    // Y = 39.7..59.2
FLANGE_H =  5.0;    // Z = 145..150
FLANGE_R =  8.0;

MOUNT_X  = [-21.8, 47.2];
MOUNT_D1 = 8.2;     // lower counterbore (fits M3 head + 7 mm washer)
MOUNT_D2 = 3.4;     // upper M3 clearance screw hole
CBORE_H  = 2.5;

// Trapezoidal RC522 PCB holes (pins down at Z=86.5, reader up at Z=123.45)
// Pin side: 33.89 mm center-to-center; Reader side: 24.73 mm; Vertical: 36.95 mm
PIN_W     = 33.89;
READER_W  = 24.73;
Z_PIN     = 86.50;
Z_READER  = Z_PIN + 36.95; // 123.45 (top of 59.6 mm PCB clears Z=145 flange)
PCB_HOLES = [
    [CX - PIN_W / 2,    Z_PIN],
    [CX + PIN_W / 2,    Z_PIN],
    [CX - READER_W / 2, Z_READER],
    [CX + READER_W / 2, Z_READER]
];
PCB_D     = 4.5;    // M3 brass heat-set insert
PCB_DEPTH = 4.6;    // stops safely short of card slot at Y=50.2 (5.5 mm deep)

module rounded_rect_2d(w, d, r) {
    hull() {
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (w / 2 - r), sy * (d / 2 - r)])
                circle(r = r);
    }
}

difference() {
    union() {
        // Main card-slot housing
        translate([CX - BODY_W / 2, CY - BODY_D / 2, Z_BOT])
            cube([BODY_W, BODY_D, Z_TOP - Z_BOT]);

        // Top mounting flange (Z = 145..150)
        translate([CX, CY, Z_TOP - FLANGE_H])
            linear_extrude(height = FLANGE_H)
                rounded_rect_2d(FLANGE_W, FLANGE_D, FLANGE_R);
    }

    // Card slot cutout (Z = 85..150)
    translate([CX - SLOT_W / 2, SLOT_Y0, SLOT_Z0])
        cube([SLOT_W, SLOT_D, Z_TOP - SLOT_Z0 + 0.1]);

    // 2 countersunk M3 flange mounting holes (for M3 x 8 mm countersunk screws)
    for (mx = MOUNT_X) {
        translate([mx, CY, Z_TOP - FLANGE_H - 0.1])
            cylinder(h = FLANGE_H + 0.2, d = 3.4);
        translate([mx, CY, Z_TOP - FLANGE_H - 0.05])
            cylinder(h = 1.65, d1 = 6.6, d2 = 3.4);
    }

    // 4 RC522 PCB blind M3 insert holes from front face (Y = 44.7..49.3)
    for (p = PCB_HOLES)
        translate([p[0], CY - BODY_D / 2 - 0.1, p[1]])
            rotate([-90, 0, 0])
            cylinder(h = PCB_DEPTH + 0.1, d = PCB_D);
}
}

part_rfidslot();
