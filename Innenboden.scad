module part_innenboden() {
// Innenboden (floor plate) with M2 PCB standoffs + Energizer UE5035C upright cradle.
$fn = 64;

L      = 148;  // overall plate length  (X)
W      = 148;  // overall plate width   (Y)
T_DISC = 0;    // remove lower disc so the entire plate prints flat on the bed
T_SLAB = 1.6;  // stiffer 1.6 mm plate (8 layers at 0.20 mm)
Z_BOT  = 5.0;  // sits directly on Korpus's Z=5.0 base plate
D_DISC = 98;   // lower disc diameter (unused when T_DISC = 0)

CUT_L = 16;    // left corner cut depth along X
CUT_R = 20;    // right corner cut depth along X
CUT_Y = 20;    // corner cut depth along Y

// --- PCB mounting parameters (89 x 52 mm perfboard, 2 mm holes) ---
PCB_CX     =  5.0;
PCB_CY     =  0.0;
PCB_HOLE_X = 35.5;  // 37.5 - 2.0
PCB_HOLE_Y = 78.5;  // 80.5 - 2.0
STANDOFF_H =  6.0;  // sized for M2 x 12 mm screws + M2 nuts underneath
STANDOFF_D =  6.0;
HOLE_D     =  2.4;  // M2 clearance through-hole

// --- UE5035C Power Bank Cradle (14 x 69 x 105 mm, button on -Y at X=43.6, Z=91.3) ---
BANK_CX    = 43.6;  // centered between floor PCB (+31.05) and +X pillar (+55.0)
BANK_Y0    = -72.0; // -Y button face (3.2 mm gap to Hinten inner wall at -75.2)
BANK_T     = 14.4;  // 14.0 mm + 0.4 mm slip fit
BANK_W     = 69.4;  // 69.0 mm + 0.4 mm slip fit
CRADLE_W   = 2.4;   // cradle wall thickness
CRADLE_H   = 75.0;  // Z = 6.6 .. 81.6 (below button at Z=91.3)
LIP_H      = 39.0;  // lower -Y retaining lip (Z = 6.6 .. 45.6)

Z_TOP = Z_BOT + T_DISC + T_SLAB; // 6.6

PCB_HOLES = [
    [PCB_CX - PCB_HOLE_X / 2, PCB_CY - PCB_HOLE_Y / 2],
    [PCB_CX - PCB_HOLE_X / 2, PCB_CY + PCB_HOLE_Y / 2],
    [PCB_CX + PCB_HOLE_X / 2, PCB_CY - PCB_HOLE_Y / 2],
    [PCB_CX + PCB_HOLE_X / 2, PCB_CY + PCB_HOLE_Y / 2]
];

difference() {
    union() {
        // Lower disc (only if T_DISC > 0)
        if (T_DISC > 0)
            translate([0, 0, Z_BOT])
                cylinder(h = T_DISC, d = D_DISC);

        // Flat floor slab, Z = 5.0 .. 6.6
        translate([0, 0, Z_BOT + T_DISC])
            linear_extrude(height = T_SLAB)
                polygon(points = [
                    [ -L/2,            -W/2 + CUT_Y ],
                    [ -L/2 + CUT_L,    -W/2 + CUT_Y ],
                    [ -L/2 + CUT_L,    -W/2        ],
                    [  L/2 - CUT_R,    -W/2        ],
                    [  L/2 - CUT_R,    -W/2 + CUT_Y ],
                    [  L/2,            -W/2 + CUT_Y ],
                    [  L/2,             W/2 - CUT_Y ],
                    [  L/2 - CUT_R,     W/2 - CUT_Y ],
                    [  L/2 - CUT_R,     W/2        ],
                    [ -L/2 + CUT_L,     W/2        ],
                    [ -L/2 + CUT_L,     W/2 - CUT_Y ],
                    [ -L/2,             W/2 - CUT_Y ],
                ]);

        // 4 PCB standoff bosses
        for (p = PCB_HOLES)
            translate([p[0], p[1], Z_TOP - 0.05])
                cylinder(h = STANDOFF_H + 0.05, d = STANDOFF_D);

        // UE5035C Power Bank Cradle (-X, +X, +Y walls)
        difference() {
            translate([BANK_CX - BANK_T/2 - CRADLE_W, BANK_Y0, Z_TOP - 0.05])
                cube([BANK_T + 2*CRADLE_W, BANK_W + CRADLE_W, CRADLE_H + 0.05]);
            translate([BANK_CX - BANK_T/2, BANK_Y0 - 0.1, Z_TOP])
                cube([BANK_T, BANK_W + 0.1, CRADLE_H + 0.2]);
        }

        // Lower -Y retaining lip
        translate([BANK_CX - BANK_T/2 - CRADLE_W, BANK_Y0 - 2.0, Z_TOP - 0.05])
            cube([BANK_T + 2*CRADLE_W, 2.05, LIP_H + 0.05]);
    }

    // 4 M2 PCB through-holes
    for (p = PCB_HOLES)
        translate([p[0], p[1], Z_BOT - 0.1])
            cylinder(h = T_DISC + T_SLAB + STANDOFF_H + 0.2, d = HOLE_D);

    // 16.4 x 5.0 mm flat-top locking clip slots through -X and +X cradle walls (Z = Z_TOP + 52..57)
    translate([BANK_CX - BANK_T/2 - CRADLE_W - 0.5, BANK_Y0 + BANK_W/2 - 8.2, Z_TOP + 52.0])
        cube([BANK_T + 2*CRADLE_W + 1.0, 16.4, 5.0]);
}
}

part_innenboden();
