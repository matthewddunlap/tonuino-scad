module part_kartenbox() {
// Card-slot box ("Kartenbox") — open-top, closed-bottom box
// Geometry (from Kartenbox.stl, origin at floor centre):
//   outer footprint : 95 (X) x 70 (Y)  with rounded corners r = 2
//   height          : 35 (Z)
//   wall thickness  : 1  -> inner footprint 93 x 68, rounded corners r = 1
//   floor thickness : 1  (solid base; interior cavity starts at z = 1)
//   top             : open (no lid)
// Build: outer rounded box  minus  inner rounded cavity (z=1 .. top).
// Parametric + OpenSCAD-2019-compatible (no cone / no center=cube).

// ---- Parameters ----
w     = 95;   // outer X
d     = 70;   // outer Y
h     = 35;   // height (Z)
wall  = 1;    // wall + floor thickness
r_out = 2;    // outer corner radius
r_in  = 1;    // inner corner radius
$fn   = 64;

// ---- helpers ----
// Axis-aligned rounded-rectangle box: footprint W x D, height H, corner radius r.
// Centred in X,Y; base at z=0.  = central cross band + 4 corner cylinders.
module round_box(W, D, H, r) {
  // central vertical band (full D) + horizontal band (full W)
  translate([-(W-2*r)/2, -D/2, 0]) cube([W-2*r, D, H]);
  translate([-W/2, -(D-2*r)/2, 0]) cube([W, D-2*r, H]);
  // 4 rounded corners
  for (sx = [-1, 1]) for (sy = [-1, 1])
    translate([sx*(W/2 - r), sy*(D/2 - r), 0])
      cylinder(h = H, d = 2*r, $fn = $fn);
}

// ---- main ----
difference() {
  round_box(w, d, h, r_out);
  translate([0, 0, wall]) {
    round_box(w - 2*wall, d - 2*wall, h, r_in);
  }
}
}

part_kartenbox();
