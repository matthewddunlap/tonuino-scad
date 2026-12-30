TEST_COUPON = false; // Set true to render a 120x120mm test-fit print coupon flat on the bed

module part_vorn(test_coupon = TEST_COUPON) {
    $fn = 96;

    // TonUINO "Vorn" front speaker panel
    X_FRONT = -85.0;
    X_BACK  = -75.0;
    THICK   = X_BACK - X_FRONT;

    Y_MAX = 80.2;
    Z_BOT = -5.0;
    Z_TOP = 160.0;
    EDGE_R = 10.0;

    COUPON_SIZE = 120.0;

    // Speaker
    // Driver: Dayton Audio PC105-4 (295-158), 4" nominal.
    // Measured from physical unit:
    // - Collar OD Ø102.0±0.3, steel step ~2.4mm behind ears, gasket ~3.6mm uncompressed
    // - Tapered basket start ~Ø93mm
    // - Adjacent mounting slot spacing 80.5 mm (~Ø113.8 bolt circle)
    SPK_Z = 75.5;

    // Two-step cutout: front counterbore clears Ø102 collar; smaller through-hole
    // leaves a 3.75 mm radial shelf to compress and seal the rear foam gasket.
    SPK_STEP_D     = 103.4;
    SPK_STEP_DEPTH = 3.4;
    SPK_THRU_D     = 94.2;

    // Terminal relief pockets on all 4 cardinal sides of inside face (X_BACK)
    TERM_W     = 35.0; // Width centered on terminals
    TERM_EXT   = 3.0;  // Radial extension past the thru-hole edge
    TERM_DEPTH = 3.0;  // Depth from X_BACK toward X_FRONT

    // M3 brass heat-set inserts for speaker mounting (from X_FRONT)
    SPK_INSERT_D     = 4.5;
    SPK_INSERT_DEPTH = 5.5;

    // M3 brass heat-set inserts for round speaker grille (from X_FRONT)
    GRILLE_INSERT_D     = 4.5;
    GRILLE_INSERT_DEPTH = 5.5;
    GRILLE_SCREW_POS = [
        [  0.0, SPK_Z - 58.0], [  0.0, SPK_Z + 58.0],
        [-58.0, SPK_Z       ], [ 58.0, SPK_Z       ]
    ];

    // Four mounting points from measured 80.5 mm adjacent slot spacing
    SPK_MOUNT = 80.5 / 2;

    SPK_SCREW_POS = [
        [-SPK_MOUNT, SPK_Z - SPK_MOUNT],
        [-SPK_MOUNT, SPK_Z + SPK_MOUNT],
        [ SPK_MOUNT, SPK_Z - SPK_MOUNT],
        [ SPK_MOUNT, SPK_Z + SPK_MOUNT]
    ];

    // Existing enclosure mounting holes (M3 brass heat-set inserts from X_BACK)
    SCREW_D = 4.5;
    SCREW_DEPTH = 5.5;

    SCREW_POS = [
        [-65.0,  25.0], [-65.0, 125.0],
        [ 65.0,  25.0], [ 65.0, 125.0]
    ];

    module vorn_outer() {
        YC = Y_MAX - EDGE_R;
        ZC = Z_TOP - EDGE_R;

        intersection() {
            hull() {
                for (sy = [-1, 1]) {
                    translate([
                        X_BACK,
                        sy * YC,
                        Z_BOT - EDGE_R
                    ])
                        cylinder(
                            h = ZC - (Z_BOT - EDGE_R),
                            r = EDGE_R
                        );

                    translate([X_BACK, sy * YC, ZC])
                        sphere(r = EDGE_R);
                }
            }

            translate([X_FRONT, -Y_MAX, Z_BOT])
                cube([THICK, 2 * Y_MAX, Z_TOP - Z_BOT]);
        }
    }

    module coupon_outer() {
        translate([
            X_FRONT,
            -COUPON_SIZE / 2,
            SPK_Z - COUPON_SIZE / 2
        ])
            cube([THICK, COUPON_SIZE, COUPON_SIZE]);
    }

    module vorn_geom() {
        difference() {
            if (test_coupon) {
                coupon_outer();
            } else {
                vorn_outer();
            }

            // Speaker front counterbore (clears Ø102.0 collar)
            translate([X_FRONT - 0.5, 0, SPK_Z])
                rotate([0, 90, 0])
                    cylinder(
                        h = SPK_STEP_DEPTH + 0.5,
                        d = SPK_STEP_D
                    );

            // Speaker inner through-hole (leaves gasket sealing shelf)
            translate([X_FRONT - 0.5, 0, SPK_Z])
                rotate([0, 90, 0])
                    cylinder(
                        h = THICK + 1.0,
                        d = SPK_THRU_D
                    );

            // Speaker terminal relief pockets on all 4 sides of inside face (X_BACK)
            for (a = [0, 90, 180, 270])
                translate([0, 0, SPK_Z])
                    rotate([a, 0, 0])
                        translate([
                            X_BACK - TERM_DEPTH,
                            -TERM_W / 2,
                            -(SPK_THRU_D / 2 + TERM_EXT)
                        ])
                            cube([
                                TERM_DEPTH + 0.5,
                                TERM_W,
                                SPK_THRU_D / 2 + TERM_EXT
                            ]);

            // Four blind M3 heat-set insert holes from front face (X_FRONT)
            for (p = SPK_SCREW_POS)
                translate([X_FRONT - 0.1, p[0], p[1]])
                    rotate([0, 90, 0])
                        cylinder(
                            h = SPK_INSERT_DEPTH + 0.1,
                            d = SPK_INSERT_D
                        );

            // Existing enclosure mounting holes (blind M3 inserts from X_BACK)
            if (!test_coupon) {
                for (p = SCREW_POS)
                    translate([
                        X_BACK - SCREW_DEPTH,
                        p[0],
                        p[1]
                    ])
                        rotate([0, 90, 0])
                            cylinder(
                                h = SCREW_DEPTH + 0.2,
                                d = SCREW_D
                            );
            }

            // Four blind M3 heat-set insert holes for speaker grille (from X_FRONT)
            for (p = GRILLE_SCREW_POS)
                translate([X_FRONT - 0.1, p[0], p[1]])
                    rotate([0, 90, 0])
                        cylinder(
                            h = GRILLE_INSERT_DEPTH + 0.1,
                            d = GRILLE_INSERT_D
                        );
        }
    }

    if (test_coupon) {
        // Lay flat on XY bed: X_BACK at Z=0, front counterbore facing up at Z=THICK
        rotate([0, 90, 0])
            translate([-X_BACK, 0, -SPK_Z])
                vorn_geom();
    } else {
        vorn_geom();
    }
}

part_vorn();