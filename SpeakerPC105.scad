module part_speaker() {
$fn = 64;

// TonUINO PC105-4 speaker envelope (worst-case clearance model) — NOT printable, for visualization only.
// Ref: Dayton Audio 295-158: flange Ø102, total depth 60.0, magnet Ø80.
//
// Origin at flange front-face center (the face that sits flush on Vorn's inside face).
// Body extends toward +X (into the enclosure).
//   Flange disc:  Ø102, X = 0..5.2
//   Cone body:    Ø102 → Ø80, X = 5.2..60.0
//   Rear (magnet face): Ø80 flat, X = 60.0
// Total depth from flange front to magnet face = 60.0 mm.

// rotate([0,90,0]): local +Z → +X, local +Y → −Z (cylinder axis goes along +X)
// flange disc (Ø102, 5.2 mm thick, X = 0..5.2)
translate([0,0,0]) rotate([0,90,0]) cylinder(h = 5.2, d = 102.0, center = false);
// cone body (Ø102 → Ø80, 54.8 mm long, X = 5.2..60.0)
translate([5.2,0,0]) rotate([0,90,0]) cylinder(h = 54.8, d1 = 102.0, d2 = 80.0, center = false);
}

part_speaker();
