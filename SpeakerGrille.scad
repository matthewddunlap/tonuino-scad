// Round Sunflower Speaker Grille for Dayton Audio PC105-4 on Vorn
// Prints FACE-DOWN on the build plate (Z = 0) with NO supports.
// Screws: M3 x 8 mm countersunk (with SCREW_TYPE="countersunk")
//      or M3 x 6 mm button-head (with SCREW_TYPE="button")

SCREW_TYPE = "countersunk"; // "countersunk" (90-deg flat head) or "button" (ISO 7380)

module part_speaker_grille(screw_type = SCREW_TYPE) {
    $fn = 96;

    D_FRONT = 122.0;    // front face outer diameter
    D_REAR  = 130.0;    // rear face outer diameter (1.6 mm rim around 45-deg ears)
    TAPER_H = 4.0;      // 45-deg chamfer height
    THICK   = 7.0;      // total height

    FACE_THK      = 3.0;   // 3.0 mm front face (leaves 4.0 mm cone clearance)
    CONE_RECESS_D = 102.0; // center cone/surround clearance diameter
    FRAME_W       = 107.0; // clears 105x105 speaker frame
    FRAME_D       = 126.8; // clears Ø126.0 corner ears
    FRAME_DEPTH   = 3.2;   // clears ~1.5 mm steel ears + M3 screw heads/washers

    OPEN_D = 94.0;      // sunflower opening diameter

    // Sunflower parameters
    CORE_R    = 20.5;   // center seed-disc radius
    SEED_D    = 3.6;    // seed hole diameter
    N_PETALS  = 14;     // number of petals around rim
    PETAL_RIB = 2.4;    // petal outline wall thickness

    BOLT_R  = 58.0;     // cardinal mounting radius (matches Vorn)
    BOLT_D  = 3.4;      // M3 clearance
    HEAD_D  = 6.6;      // clears 6.0 mm countersunk or 5.7 mm button head
    CSINK_Z = 2.2;      // top-of-head depth -> use M3 x 8 mm countersunk screws
    CSINK_H = (HEAD_D - BOLT_D) / 2; // 1.6 mm (90-deg cone)
    BTN_H   = 3.5;      // flat counterbore depth -> use M3 x 6 mm button-head screws

    module petal_outer_2d() {
        hull() {
            translate([20.5, 0]) circle(d = 6.5);
            translate([34.5, 0]) circle(d = 12.0);
            translate([45.5, 0]) circle(d = 4.2);
        }
    }

    module sunflower_2d() {
        intersection() {
            circle(d = OPEN_D + 2.0); // cleanly ties petal tips into rim
            difference() {
                union() {
                    circle(r = CORE_R);
                    for (i = [0 : N_PETALS - 1]) {
                        rotate([0, 0, i * (360 / N_PETALS)])
                            difference() {
                                petal_outer_2d();
                                offset(delta = -PETAL_RIB)
                                    petal_outer_2d();
                                circle(r = CORE_R - 1.0);
                            }
                    }
                }

                // Symmetric center seed holes (1 + 6 + 12, uniform ~7.2 mm spacing)
                circle(d = SEED_D);
                for (i = [0 : 5])
                    rotate([0, 0, i * 60])
                        translate([7.2, 0])
                            circle(d = SEED_D);
                for (i = [0 : 11])
                    rotate([0, 0, i * 30 + 15])
                        translate([14.2, 0])
                            circle(d = SEED_D);
            }
        }
    }

    union() {
        // Outer bezel + mounting holes (with center OPEN_D completely cut through)
        difference() {
            union() {
                cylinder(h = TAPER_H, d1 = D_FRONT, d2 = D_REAR);
                translate([0, 0, TAPER_H])
                    cylinder(h = THICK - TAPER_H, d = D_REAR);
            }

            // Through opening for sunflower face
            translate([0, 0, -0.1])
                cylinder(h = THICK + 0.2, d = OPEN_D);

            // Center cone/surround clearance pocket (Z = FACE_THK .. THICK)
            translate([0, 0, FACE_THK])
                cylinder(h = THICK - FACE_THK + 0.1, d = CONE_RECESS_D);

            // Exact speaker-frame & screw-head relief (Z = THICK - FRAME_DEPTH .. THICK)
            translate([0, 0, THICK - FRAME_DEPTH])
                linear_extrude(height = FRAME_DEPTH + 0.1)
                    intersection() {
                        square([FRAME_W, FRAME_W], center = true);
                        circle(d = FRAME_D);
                    }

            // 4 cardinal M3 mounting holes
            for (a = [0, 90, 180, 270])
                rotate([0, 0, a])
                    translate([BOLT_R, 0, 0]) {
                        translate([0, 0, -0.1])
                            cylinder(h = THICK + 0.2, d = BOLT_D);

                        if (screw_type == "countersunk") {
                            translate([0, 0, -0.1])
                                cylinder(h = CSINK_Z + 0.1, d = HEAD_D);
                            translate([0, 0, CSINK_Z - 0.01])
                                cylinder(h = CSINK_H + 0.02, d1 = HEAD_D, d2 = BOLT_D);
                        } else {
                            translate([0, 0, -0.1])
                                cylinder(h = BTN_H + 0.1, d = HEAD_D);
                        }
                    }
        }

        // Sunflower grille face (Z = 0 .. FACE_THK)
        linear_extrude(height = FACE_THK)
            sunflower_2d();
    }
}

part_speaker_grille();