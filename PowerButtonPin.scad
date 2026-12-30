// Removable snap-in push-button pin (installs & removes from OUTSIDE).
// Prints FLAT on its side with NO supports.
module part_power_button_pin() {
    $fn = 64;

    intersection() {
        // Trim ~0.45 mm off the bottom for clean bed contact
        translate([-10, -10, -3.3])
            cube([20, 20, 20]);

        rotate([-90, 0, 0])
        difference() {
            union() {
                // Z = 0.0 .. 3.5 : Ø7.5 mm outer shaft (sits ~1.0 mm proud)
                cylinder(h = 3.5, d = 7.5);
                // Z = 3.5 .. 4.0 : 45-deg removal ramp (Ø7.5 -> Ø8.5 mm)
                translate([0, 0, 3.5])
                    cylinder(h = 0.5, d1 = 7.5, d2 = 8.5);
                // Z = 4.0 .. 5.5 : 45-deg insertion ramp (Ø8.5 -> Ø5.6 mm)
                translate([0, 0, 4.0])
                    cylinder(h = 1.5, d1 = 8.5, d2 = 5.6);
                // Z = 5.5 .. 9.2 : Ø5.6 mm inner tip (touches UE5035C button)
                translate([0, 0, 5.5])
                    cylinder(h = 3.7, d = 5.6);
            }

            // Deeper, wider flex slot (3.2 mm wide, starts at Z = 0.8 for a 3.2 mm lever arm)
            translate([-1.6, -6.0, 0.8])
                cube([3.2, 12.0, 9.0]);
        }
    }
}

part_power_button_pin();