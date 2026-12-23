// Sagan's Blocks: CLOVER BLOCK: a light 20 mm cube made to be printed with infill, so it is light enough for its corner magnets to
// carry it sideways in midair, and still filled inside for when someone steps on it.
//
// It has no hollow box, snap lid or magnet caps. Three pieces are glued into a sandwich:
//   face   (print TWO)  outside face on the bed, magnet chambers open upward, a cross-shaped rib on top
//   middle (print ONE)  closes the chambers of both faces; the ribs fit its two cross slots
// Drop one magnet into each of the eight chambers, then glue the faces on with super glue all over. No supports anywhere.
// The glue is all that keeps the magnets in, so don't leave it out.
//
// RECOMMENDED SLICER SETTINGS (0.4 mm nozzle, 0.2 mm layers), for this block only:
//   Sparse infill pattern: Gyroid        Sparse infill density: 10 %
//   Wall loops: 2                        Top and bottom shell layers: 2 each
//   That comes to about 3.7 g, against 5.3 g for the normal cube. Stronger: 15 % and 3 wall loops (about 5 g, so it reaches less far).
//   Avoid Lightning infill: it only holds up the top skin and leaves the block empty underneath.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
include <base-cube.scad>

/* [Clover block] */
// What is pressed into it: clovers, or pointed leaves in the color and texture of the leaves line in block-looks.scad
block = "clover"; // [clover, leaves]
// What to render. Print two faces and one middle.
part = "assembled"; // [assembled, exploded, section, face, middle]
// Hollows pressed into the outside
clover_hollows = true;
// Leaves only: length and width of one hollow (mm)
leaf_l = 3.2; // [2:0.1:4]
leaf_w = 1.7; // [1:0.1:2.5]
// Clover only: size of one hollow across (mm)
clover_d = 2.7; // [2:0.1:3]
// Depth of the hollows on the sides, and on the top and bottom (mm)
clover_depth = 1.0; // [0.2:0.1:1.6]
clover_depth_flat = 0.6; // [0.2:0.2:1.0]

/* [Hidden] */
block_check = false;
assert(block == "clover" || block == "leaves", "block must be clover or leaves");
// Finer texture than the other blocks, so the magnets can sit closer to the outside
texture_deep = 0.2;
texture_shallow = 0.2;
side_1_top = "none"; side_2_north = "none"; side_3_east = "none"; side_4_south = "none"; side_5_west = "none"; lid_connector = "none";
two_lids = false;
corner_magnets = false;      // this block places its own chambers
cube_standalone = false;

function clover_map() = [for (r = [0:11]) r % 3 == 1 ? "..-..-..-..." : "............"];
function pattern(b) = b == "leaves" ? styled(b) : [[["lime", color_lime]], 0, 0, 0, clover_map(), clover_map(), clover_map(), clover_map(), clover_map(), true];

lw = magnet_wall + texture_deep;            // chamber to the outside
lo = S/2 - lw; li = lo - magnet_pocket;     // chamber, measured from the middle of the block
face_h = lw + magnet_pocket;                // height of a face piece without its rib
rib_w = 2.7; rib_l = 14; rib_h = 1.0; rib_gap = 0.15;
assert(li - rib_w/2 - rib_gap >= 0.8, "The magnets are too big for the rib between them");

// Hollows: [across, up, angle], from the middle of a side. Beside the magnets only the middle strip is free.
side_spots = [[-1.4, -6.6, 45], [1.4, -4.4, -45], [-1.4, -1.6, 45], [1.6, 0.8, -45], [-1.4, 3.8, 45], [1.4, 6.6, -45],
               [-6.6, -2.4, -45], [-4.6, 1.8, 45], [-7.2, 2.6, -45], [4.8, -1.8, 45], [7.2, -2.6, -45], [6.4, 2.2, 45]];
flat_spots = [for (a = [0:90:270]) each [[a, -1.2, 4.7, 45], [a, 1.2, 7.0, -45]]];
module clover2d() if (block == "leaves") { r = (leaf_l*leaf_l + leaf_w*leaf_w) / (4*leaf_w); intersection() { translate([0, r - leaf_w/2]) circle(r, $fn = 60); translate([0, leaf_w/2 - r]) circle(r, $fn = 60); } }
  else for (a = [90, 210, 330]) rotate(a) translate([clover_d/4, 0]) circle(d = clover_d/2, $fn = 24);
module hollows() {
  for (a = [0:90:270]) rotate(a) for (l = side_spots) translate([l[0], -S/2 - 1, S/2 + l[1]]) rotate([-90, 0, 0]) rotate(l[2]) linear_extrude(1 + clover_depth) clover2d();
  for (z = [-1, S - clover_depth_flat]) for (l = flat_spots) translate([0, 0, z]) rotate(l[0]) translate([l[1], l[2]]) rotate(l[3]) linear_extrude(1 + clover_depth_flat) clover2d();
}
module outside() difference() {
  translate([-S/2, -S/2, 0]) cube(S);
  if (texture_on) {
    side_texture_cuts();
    // top and bottom: both print on the bed, so the texture stays away from the edge there
    for (z = [-1, S - texture_shallow]) translate([0, 0, z]) linear_extrude(1 + texture_shallow) intersection() {
      square(S - 2*max(bed_rim, texture_deep + bed_rim), center = true);
      union() for (lv = ["#", "-"]) map2d(face_tex(z < 0 ? "bottom" : "top"), lv, z < 0);
    }
  }
  if (clover_hollows) hollows();
}
module rib(g) for (a = [0, 90]) rotate(a) square([rib_l + 2*g, rib_w + 2*g], center = true);
module slab(z0, z1) intersection() { outside(); translate([-S, -S, z0]) cube([2*S, 2*S, z1 - z0]); }
module chambers() for (x = [-1, 1], y = [-1, 1]) translate([x*(li + lo)/2, y*(li + lo)/2, lw + 5]) cube([magnet_pocket, magnet_pocket, 10], center = true);
// The top face is the bottom face turned over, so both are the same print
module face() {
  difference() { slab(-1, face_h); chambers(); }
  translate([0, 0, face_h - eps]) linear_extrude(rib_h + eps) rib(0);
}
module middle() difference() {
  slab(face_h, S - face_h);
  for (z = [face_h - 1, S - face_h - rib_h - 0.2]) translate([0, 0, z]) linear_extrude(rib_h + 1.2) rib(rib_gap);
}
module clover_all(d = 0) {
  color(slots[0][1]) { render(convexity = 10) face(); translate([0, 0, d]) render(convexity = 10) middle();
    translate([0, 0, S + 2*d]) rotate([180, 0, 0]) render(convexity = 10) face(); }
}
if (part == "assembled") clover_all();
else if (part == "exploded") clover_all(8);
else if (part == "section") difference() { clover_all(); translate([-S, -2*S - (li + lo)/2, -1]) cube([2*S, 2*S, S + 2]); }
else if (part == "face") face();
else if (part == "middle") translate([0, 0, -face_h]) middle();
