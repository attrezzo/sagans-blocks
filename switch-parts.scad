// Sagan's Blocks: Toggle switch parts: an MTS-102 mini toggle switch hangs under the top of a block by its threaded bushing. A housing
// plate hides the nut, and a handle presses onto the switch's metal lever.
//
// This file draws nothing by itself. A block file includes it AFTER base-cube.scad and places the pieces:
//   bushing_cut()  hole through the top for the bushing        boss()          extra thickness under the top
//   base_part()    the housing plate, bottom on the block top  handle_part()   the handle, hole end down
//   switch_model() grey stand-in of the switch (preview)       place_handle()  puts the handle on the lever
// All of them are drawn with the switch on the Z axis and the throw along X; the block file moves and turns them.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Switch (MTS-102, from the datasheet)] */
// Thread diameter of the bushing (M6 = 6; 1/4 inch = 6.35)
bushing_d = 6; // [5:0.05:7]
// Bushing length above the switch body
bushing_len = 9; // [5:0.5:12]
// Switch body size along X (the throw direction)
body_x = 13.2; // [10:0.1:15]
// Switch body size along Y
body_y = 7.9; // [6:0.1:10]
// Switch body height along Z
body_z = 9.5; // [7:0.1:12]
// Lug length below the body
lug_len = 4; // [2:0.5:8]
// Metal lever length above the bushing
lever_len = 11; // [6:0.5:16]
// Lever diameter at its tip
lever_tip_d = 3; // [2:0.05:5]
// Lever diameter where it leaves the bushing
lever_root_d = 4; // [2:0.05:6]
// Nut width across flats
nut_af = 10; // [7:0.1:12]
// Nut thickness (add any washer under it)
nut_h = 2; // [1:0.1:4]

/* [Mount in the block] */
// Hole through the TOP (+Z) face for the bushing
bushing_hole_d = 6.3; // [5.5:0.05:7.5]
// Extra panel thickness under the TOP (+Z) face, inside the block (shortens the exposed bushing)
boss_h = 1.5; // [0:0.1:4]
// Width of the boss along X and Y
boss_w = 12; // [8:0.5:14]

/* [Housing plate] */
// Diameter of the round housing plate at the block, or length of the square one along the throw
base_x = 15; // [13.5:0.25:18]
// Square plate only: its other side
base_y = 12.5; // [12.5:0.25:18]
// Gap from the base's TOP (+Z) face down to the bushing top; 0 = flush
base_top_gap = 0; // [-1:0.1:2]
// Clearance around the nut pocket, per side
nut_clear = 0.2; // [0:0.05:0.6]

/* [Handle] */
// Handle width across its flats
handle_w = 5.5; // [3.5:0.25:7]
// Handle length along its axis
handle_len = 12.5; // [8:0.25:20]
// Depth of the round hole that takes the metal lever
handle_hole_depth = 9.5; // [3:0.5:11]
// Extra diameter on the handle hole (0 = press fit; printed holes come out a little small)
handle_hole_clear = 0; // [-0.2:0.05:0.4]

/* [Scan subtraction] */
// Path of a scanned switch STL to cut out of the block, base and handle (blank = use the datasheet stand-in)
switch_stl = "";
// Scan placement: the STL's origin goes on the bushing shoulder (top of the switch body), bushing along +Z
switch_stl_offset = [0, 0, 0];
// Scale the scan up a little for clearance
switch_stl_scale = 1.02; // [1:0.005:1.1]

/* [Hidden] */
include <settings.scad>
// Square housing plate and handle instead of the round ones. The battery case replaces this with its own answer.
function switch_square() = false;
panel_t = top_thickness + boss_h;
shoulder_z = cube_size - panel_t;                    // top of the switch body
bush_top_z = shoulder_z + bushing_len;       // top of the bushing
base_h = bush_top_z - cube_size - base_top_gap;      // the base stands on the block top
pivot_z = bush_top_z;                        // lever pivot taken at the bushing top
handle_z0 = pivot_z + lever_len - handle_hole_depth;   // handle bottom, measured along the lever
nut_ac = nut_af / cos(30);
below_space = shoulder_z - lid_thickness - body_z - lug_len;
function lever_d_at(h) = lever_root_d + (lever_tip_d - lever_root_d) * h / lever_len;

assert(base_h >= nut_h + 0.6, "the base is too low to hide the nut: lower boss_h or base_top_gap");
assert(below_space >= 0, str("switch lugs hit the lid by ", -below_space, " mm: lower boss_h"));
assert(nut_ac + 2*nut_clear/cos(30) + 1.6 <= base_x - 0.7, "nut pocket breaks through the housing plate: enlarge base_x or lower nut_af");
assert(handle_hole_depth < handle_len - 1, "handle hole too deep for handle_len");
assert(handle_w >= lever_d_at(lever_len - handle_hole_depth) + 1.2, "handle walls around the lever are under 0.6 mm: raise handle_w or lower handle_hole_depth");

// ---------------------------------------------------------------------------
// The switch stand-in (switch frame: origin on the bushing shoulder, bushing along +Z)
// ---------------------------------------------------------------------------
module switch_model(throw = 0, nut = true) {
  if (switch_stl != "") translate(switch_stl_offset) scale(switch_stl_scale) import(switch_stl);
  else {
    translate([-body_x/2, -body_y/2, -body_z]) cube([body_x, body_y, body_z]);
    for (i = [-1:1]) translate([i*4.7 - 1, -0.25, -body_z - lug_len]) cube([2, 0.5, lug_len + eps]);
    cylinder(d = bushing_d, h = bushing_len);
    if (nut) translate([0, 0, panel_t]) cylinder(d = nut_ac, h = nut_h, $fn = 6);
    translate([0, 0, bushing_len]) rotate([0, throw, 0]) cylinder(d1 = lever_root_d, d2 = lever_tip_d, h = lever_len);
  }
}
module at_switch() translate([0, 0, shoulder_z]) children();

// ---------------------------------------------------------------------------
// The block: the cube shell with a bushing hole through the TOP (+Z) face and a boss under it
// ---------------------------------------------------------------------------
module bushing_cut() {
  translate([0, 0, shoulder_z - eps]) cylinder(d = bushing_hole_d, h = panel_t + 1);
  if (switch_stl != "") at_switch() switch_model(0, false);
}
module boss() {
  if (boss_h > 0) translate([-boss_w/2, -boss_w/2, shoulder_z]) cube([boss_w, boss_w, boss_h + eps]);
}
// ---------------------------------------------------------------------------
// The housing plate over the nut, bottom on the block's TOP (+Z) face
// ---------------------------------------------------------------------------
module base_part() {
  // round housing plate, a little narrower at the top, or a plain square one
  difference() {
    if (switch_square()) translate([-base_x/2, -base_y/2, 0]) cube([base_x, base_y, base_h]);
    else cylinder(d1 = base_x, d2 = base_x - 1.5, h = base_h, $fn = 96);
    translate([0, 0, -1]) cylinder(d = bushing_hole_d, h = base_h + 2);
    translate([0, 0, -eps]) cylinder(d = nut_ac + 2*nut_clear/cos(30), h = nut_h + 0.3, $fn = 6);
    if (switch_stl != "") translate([0, 0, -cube_size]) at_switch() switch_model(0);
  }
}

// ---------------------------------------------------------------------------
// The handle: six-sided sleeve, bottom end has the round hole for the lever
// ---------------------------------------------------------------------------
module handle_part() {
  hd0 = lever_d_at(lever_len - handle_hole_depth) + handle_hole_clear;   // at the handle's bottom end
  hd1 = lever_tip_d + handle_hole_clear;                                 // at the bottom of the hole
  difference() {
    // six-sided handle with a chamfered end, or a plain square one
    if (switch_square()) translate([-handle_w/2, -handle_w/2, 0]) cube([handle_w, handle_w, handle_len]);
    else union() {
      cylinder(d = handle_w / cos(30), h = handle_len - 0.8 + eps, $fn = 6);
      translate([0, 0, handle_len - 0.8]) cylinder(d1 = handle_w / cos(30), d2 = handle_w / cos(30) - 1.6, h = 0.8, $fn = 6);
    }
    translate([0, 0, -eps]) cylinder(d1 = hd0, d2 = hd1, h = handle_hole_depth + eps);
    if (switch_stl != "") translate([0, 0, -(handle_z0 - shoulder_z)]) switch_model(0);
  }
}

module place_handle(throw, lift = 0) {
  translate([0, 0, pivot_z]) rotate([0, throw, 0]) translate([0, 0, handle_z0 - pivot_z + lift]) children();
}
