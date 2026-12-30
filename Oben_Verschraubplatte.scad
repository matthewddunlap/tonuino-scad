module part_oben_verschraubplatte() {
// Oben_Verschraubplatte - top screw/frame plate (150 x 150 x 5)
// Coordinate frame: origin-centered XY, Z from 145..150 (matches STL).
// Updated for M3 countersunk screws (Ø3.4 through-hole, Ø6.6 90-deg countersink).

$fn = 64;

// --- geometry parameters (mm) ---------------------------------------------
plate_outer = 150;          // outer square width (X) and depth (Y)
plate_thk   = 5;            // plate thickness (Z)
plate_z0    = 145;          // bottom face Z (top face = 150)

opening_w   = 110;          // central opening width  (X)
opening_d   = 125;          // central opening depth  (Y)

hole_r      = 1.7;          // M3 through-hole radius (dia 3.4)
cnt_r       = 3.3;          // M3 countersink radius at the face (dia 6.6)
cnt_depth   = 1.6;          // 90-deg countersink depth (r: 3.30 -> 1.70 over 1.6mm)

// (x, y) centers of the four top-countersunk holes (aligns with Korpus pillars)
top_cs_holes    = [ [-67,65], [65,65], [-67,-65], [65,-65] ];
// (x, y) centers of the four bottom-countersunk holes (aligns with Oben)
bottom_cs_holes = [ [-65,40], [65,40], [-65,-40], [65,-40] ];

// --------------------------------------------------------------------------
// A through hole with a counter-sink. `face` = +1 (sink at top) or -1 (sink at bottom).
module screw_hole(x, y, face) {
  union() {
    // through hole (cylinder r=hole_r, full height)
    translate([x, y, -0.5])
      cylinder(h = plate_thk + 1, r = hole_r, $fn = 64);
    // counter-sink cone (cylinder with d1 != d2)
    if (face > 0)
      translate([x, y, plate_thk - cnt_depth])
        cylinder(h = cnt_depth + 0.05, d1 = 2 * hole_r, d2 = 2 * cnt_r, $fn = 64);
    else
      translate([x, y, -0.05])
        cylinder(h = cnt_depth + 0.05, d1 = 2 * cnt_r, d2 = 2 * hole_r, $fn = 64);
  }
}

module plate() {
  difference() {
    // solid frame
    translate([-plate_outer/2, -plate_outer/2, 0])
      cube([plate_outer, plate_outer, plate_thk]);
    // central opening
    translate([-opening_w/2, -opening_d/2, -1])
      cube([opening_w, opening_d, plate_thk + 2]);
    // 8 screw holes (4 top-sunk, 4 bottom-sunk)
    for (h = top_cs_holes)     screw_hole(h[0], h[1],  1);
    for (h = bottom_cs_holes)  screw_hole(h[0], h[1], -1);
  }
}

translate([0, 0, plate_z0]) plate();
}

part_oben_verschraubplatte();
