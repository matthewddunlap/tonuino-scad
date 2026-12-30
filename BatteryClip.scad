// Snap-on top locking clip for UE5035C in Innenboden cradle.
// Hooks into the 16.4 x 5.0 mm flat-top slots and holds the top of the bank down.
// Prints FLAT on its side with NO supports.

module part_battery_clip() {
    $fn = 32;

    CRADLE_OUTER_X = 19.2;  // 14.4 + 2*2.4 mm cradle outer width
    ARM_THK        = 2.4;   // stiff snap arms
    TOP_THK        = 2.6;   // top crossbar thickness
    CLIP_W         = 16.0;  // 0.2 mm clearance per side in 16.4 mm slot

    // Distance from top edge of slot (Z_TOP+57) to top of 105 mm bank (Z_TOP+105)
    SPAN_H         = 48.2;  // 105 - 57 = 48.0 (+0.2 mm tolerance)
    HOOK_IN        = 2.0;   // inward catch tooth into 2.4 mm cradle wall
    HOOK_H         = 3.8;   // fits inside 5.0 mm slot height

    HALF_X = CRADLE_OUTER_X / 2 + 0.15; // 9.75 mm (slight slip clearance)

    linear_extrude(height = CLIP_W) {
        // Top crossbar
        translate([-(HALF_X + ARM_THK), SPAN_H])
            square([2 * (HALF_X + ARM_THK), TOP_THK]);

        // Left & right vertical arms + inward snap hooks
        for (sx = [-1, 1]) {
            // Vertical arm
            translate([sx < 0 ? -(HALF_X + ARM_THK) : HALF_X, -HOOK_H])
                square([ARM_THK, SPAN_H + HOOK_H]);

            // Inward snap hook with 45-deg lead-in ramp on bottom
            polygon(points = [
                [sx * HALF_X,              0],
                [sx * (HALF_X - HOOK_IN),  0],
                [sx * (HALF_X - HOOK_IN), -HOOK_H * 0.45],
                [sx * HALF_X,             -HOOK_H]
            ]);
        }
    }
}

part_battery_clip();
