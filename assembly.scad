$fn = 64;
exploded = 0; // Set > 0 (e.g. 35) to inspect parts separated

show_korpus                = false;
show_innenboden            = false;
show_kartenbox             = false;
show_vorn                  = true;
show_hinten                = false;
show_oben_verschraubplatte = false;
show_oben                  = false;
show_rfidslot              = false;
show_speaker               = false;
show_speaker_grille        = true;

use <Korpus.scad>;
use <SpeakerPC105.scad>;
use <SpeakerGrille.scad>;
use <Innenboden.scad>;
use <Kartenbox.scad>;
use <Vorn.scad>;
use <Hinten.scad>;
use <Oben_Verschraubplatte.scad>;
use <Oben.scad>;
use <RFIDSlot.scad>;

if (show_korpus)                color("DimGray", 0.95)        part_korpus();
if (show_innenboden)            color("Goldenrod", 0.95)      translate([0, 0, exploded * 0.4]) part_innenboden();
if (show_kartenbox)             color("MediumSeaGreen", 0.95) translate([0, -10, 6.0 + exploded * 1.0]) part_kartenbox();
if (show_vorn)                  color("SteelBlue", 0.95)      translate([-exploded, 0, 0]) part_vorn();
if (show_hinten)                color("SlateBlue", 0.30)      translate([exploded, 0, -exploded * 0.4]) part_hinten();
if (show_oben_verschraubplatte) color("DarkOrange", 0.95)     translate([0, 0, exploded * 1.2]) part_oben_verschraubplatte();
if (show_rfidslot)              color("Crimson", 0.95)        translate([0, 0, exploded * 1.7]) part_rfidslot();
if (show_oben)                  color("CornflowerBlue", 0.90) translate([0, 0, exploded * 2.3]) part_oben();
// Speaker envelope: flange front face at X = -85 (against the exterior face of Vorn,
// baffle outside face at X = -85), flange rear at X = -79.8, magnet rear at X = -25.
// Baffle interior face at X = -75, so the speaker body passes through the grille
// opening into the enclosure with 50 mm clearance behind the baffle.
if (show_speaker)               color("MediumPurple", 0.60)   translate([-85, 0, 75.5]) part_speaker();
// Speaker grille: rear face sits flush on Vorn's front face (X = -85), front at X = -92.
if (show_speaker_grille)        color("LightSlateGray", 0.85) translate([-92 - exploded * 1.8, 0, 75.5]) rotate([0, 90, 0]) part_speaker_grille();
