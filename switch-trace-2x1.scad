// Sagan's Blocks: Switch + trace block: a switch cube joined to a cube that carries a signal trace. One shell, one 2x1 lid.
//
// Frame: millimetres. Origin = center of the BOTTOM (lid) face. The switch cube is x -20..0, the trace cube x 0..20.
// The trace runs along Y, with a female connector hole at the FRONT (-Y) and a male one at the BACK (+Y).
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

include <base-cube.scad>

/* [Part to render] */
// What to render. Print parts come out in print orientation: shell_color_1..3 (flipped, load together), lid, base, handle (top end down).
part = "assembled"; // [assembled, exploded, section, plate, shell, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, base, handle, magnet_cap]
// Show a grey stand-in of the switch in the assembled, exploded and section views (those views are never printed)
show_switch = true;
// Which pattern both cubes carry
block = "shoreline"; // [shoreline, basketweave, power_cell, plasma_pool, rift_stone, chevron_stone, seed_stone, lantern_tile, fern_cap, driftwood, facet_rock, ice_ledge, strata, star_glass, button_cap, boards]
// Lever position in the assembled view, degrees toward BACK (+Y); the real switch tilts about 12 each way
show_throw = 12; // [-12:1:12]

/* [Seam between the two cubes] */
// (the groove between cubes, seam_w and seam_d, is set in settings.scad)

/* [Switch (MTS-102, from the datasheet)] */
// Thread diameter of the bushing (M6 = 6; 1/4 inch = 6.35)
bushing_d = 6; // [5:0.05:7]
// Bushing length above the switch body
bushing_len = 9; // [5:0.5:12]
// Switch body size along the throw (Y)
body_x = 13.2; // [10:0.1:15]
// Switch body size across the throw (X)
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

/* [Mount in the switch cube] */
// Hole through the TOP (+Z) face for the bushing
bushing_hole_d = 6.3; // [5.5:0.05:7.5]
// Extra panel thickness under the TOP (+Z) face, inside the block (shortens the exposed bushing)
boss_h = 1.5; // [0:0.1:4]
// Width of the boss along X and Y
boss_w = 12; // [8:0.5:14]

/* [Housing plate] */
// Diameter of the round housing plate at the block
base_x = 15; // [13.5:0.25:18]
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

/* [Corner magnets] */
// Loose magnets in the outer corners of the 2x1 block (the corners at the seam are inside the block now). Chambers and caps as in base-cube.scad.
magnets = true;
// Trace cube: the two outer top corners that its connector holes leave free (open cups, glued caps: part = magnet_cap)
magnet_trace_top = true;
// Trace cube: the outer bottom corners its connector holes leave free (closed by the lid)
magnet_trace_bottom = true;
// Switch cube: the two outer bottom corners (closed by the lid). Its top corners are never used: the cups would hit the switch body and the boss.
magnet_switch_bottom = true;

/* [Scan subtraction] */
// Path of a scanned switch STL to cut out of the block, base and handle (blank = use the datasheet stand-in)
switch_stl = "";
// Scan placement: the STL's origin goes on the bushing shoulder (top of the switch body), bushing along +Z, throw along X of the scan
switch_stl_offset = [0, 0, 0];
// Scale the scan up a little for clearance
switch_stl_scale = 1.02; // [1:0.005:1.1]


/* [View] */
// Show the position names on the model (preview only; never exported)
show_names = false;

/* [Hidden] */
// Settings of the base block that this file fixes (everything else follows base-cube.scad):
cube_standalone = false;
corner_magnets = false;       // this file places the magnet pockets itself (see "Corner magnets" above)
magnet_texture = "keep";      // the pockets always keep magnet_wall under the deepest texture
side_1_top = "none"; side_2_north = "none"; side_3_east = "none"; side_4_south = "none"; side_5_west = "none"; lid_connector = "none";
trace_on = true;


/* [Hidden] */

LX = -S/2;               // switch cube centre, x
DX = S/2;                // trace cube centre, x
panel_t = top_thickness + boss_h;
shoulder_z = S - panel_t;
bush_top_z = shoulder_z + bushing_len;
base_h = bush_top_z - S - base_top_gap;
pivot_z = bush_top_z;
handle_z0 = pivot_z + lever_len - handle_hole_depth;
nut_ac = nut_af / cos(30);
below_space = shoulder_z - lid_thickness - body_z - lug_len;
join_x = -LX - boss_w/2 - 0.1;       // half-width of the cut that opens the two cavities into one (stops short of the boss)
fill_x = (S - lid_w) / 2 + eps;      // half-width of the plate that joins the two half lids

function lever_d_at(h) = lever_root_d + (lever_tip_d - lever_root_d) * h / lever_len;

NAMES = [
  ["LEVER", [LX, 0, S + base_h], "lever: centre of the base's TOP (+Z) face, over the switch cube"],
  ["TRACE", [DX, 0, S], "trace pad, centre of the trace cube's TOP (+Z) face"],
  ["IN", [DX, -S/2, ns_center_z], "female input hole, FRONT (-Y) wall of the trace cube"],
  ["OUT", [DX, S/2, ns_center_z], "male output hole, BACK (+Y) wall of the trace cube"],
  ["SEAM", [0, -S/2, S/2], "groove between the cubes, on the FRONT (-Y) face"],
];
echo(NAMES = NAMES);

assert(base_h >= nut_h + 0.6, "the base is too low to hide the nut: lower boss_h or base_top_gap");
assert(below_space >= 0, str("switch lugs hit the lid by ", -below_space, " mm: lower boss_h"));
assert(nut_ac + 2*nut_clear/cos(30) + 1.6 <= base_x - 0.7, "nut pocket breaks through the housing plate: enlarge base_x or lower nut_af");
assert(handle_hole_depth < handle_len - 1, "handle hole too deep for handle_len");
assert(handle_w >= lever_d_at(lever_len - handle_hole_depth) + 1.2, "handle walls around the lever are under 0.6 mm: raise handle_w or lower handle_hole_depth");
assert(seam_d < wall - 0.8, "the seam groove leaves less than 0.8 mm of wall: lower seam_d");
assert(base_x / 2 + seam_w / 2 + 0.5 < -LX, "the housing plate reaches the seam: lower base_x");
assert(join_x > wall + groove_d, "the cut between the cavities is too narrow: lower boss_w");
echo(str("Space under the switch lugs: ", below_space, " mm; base height ", base_h, " mm; handle top ", handle_z0 + handle_len, " mm"));

// ---------------------------------------------------------------------------
// Switch parts (as in switch-cube.scad, turned so the throw runs along Y)
// Switch frame: origin on the bushing shoulder, bushing along +Z, throw along local X.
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
// local X of the switch parts -> world +Y (the throw runs FRONT/BACK)
module at_toggle() translate([LX, 0, 0]) rotate([0, 0, 90]) children();
module at_switch() at_toggle() translate([0, 0, shoulder_z]) children();

module base_part() {
  // round housing plate, a little narrower at the top
  difference() {
    cylinder(d1 = base_x, d2 = base_x - 1.5, h = base_h, $fn = 96);
    translate([0, 0, -1]) cylinder(d = bushing_hole_d, h = base_h + 2);
    translate([0, 0, -eps]) cylinder(d = nut_ac + 2*nut_clear/cos(30), h = nut_h + 0.3, $fn = 6);
    if (switch_stl != "") translate([0, 0, -S]) translate([0, 0, shoulder_z]) switch_model(0);
  }
}
module handle_part() {
  hd0 = lever_d_at(lever_len - handle_hole_depth) + handle_hole_clear;
  hd1 = lever_tip_d + handle_hole_clear;
  difference() {
    // six-sided handle with a chamfered end
    union() {
      cylinder(d = handle_w / cos(30), h = handle_len - 0.8 + eps, $fn = 6);
      translate([0, 0, handle_len - 0.8]) cylinder(d1 = handle_w / cos(30), d2 = handle_w / cos(30) - 1.6, h = 0.8, $fn = 6);
    }
    translate([0, 0, -eps]) cylinder(d1 = hd0, d2 = hd1, h = handle_hole_depth + eps);
    if (switch_stl != "") translate([0, 0, -(handle_z0 - shoulder_z)]) switch_model(0);
  }
}

// ---------------------------------------------------------------------------
// The 2x1 shell: two textured cubes from the cube code side by side, the walls between them removed,
// the gap at the seam filled, one long lid recess, the seam groove, the switch mount and the trace cube's holes.
// ---------------------------------------------------------------------------
// Trace cube connector holes, in the trace cube's own frame (same slant rules as the cube: female "/", male "\")
trace_faces = [
  ["south", true, [0, -S/2, ns_center_z], long_axis([1,0,0],  [0,0,1], gender_tilt("female")), [0, 1,0]],
  ["north", true, [0,  S/2, ns_center_z], long_axis([-1,0,0], [0,0,1], gender_tilt("male")),   [0,-1,0]]
];
function free_of_trace_holes(c) = len([for (f = trace_faces) if (mag_blocked_by(f, c)) 1]) == 0;
// corner lists in each cube's own frame; only the outer ends (lever: -X, trace: +X)
sw_bot  = magnets && magnet_switch_bottom ? [[-1, 1, -1], [-1, -1, -1]] : [];
trace_top = magnets && magnet_trace_top ? [for (c = [[1, 1, 1], [1, -1, 1]]) if (free_of_trace_holes(c)) c] : [];
trace_bot = magnets && magnet_trace_bottom ? [for (c = [[1, 1, -1], [1, -1, -1]]) if (free_of_trace_holes(c)) c] : [];
echo(str("Corner magnets: switch bottom ", len(sw_bot), ", trace top ", len(trace_top), " (caps to print: ", len(trace_top), "), trace bottom ", len(trace_bot)));

module trace_holes() translate([DX, 0, 0]) for (f = trace_faces) at_face(f) conn_slot_local(wall);

module seam_groove(lid = false) {
  if (lid) translate([-seam_w/2, -S, -1]) cube([seam_w, 2*S, 1 + seam_d]);
  else {
    translate([-seam_w/2, -S, S - seam_d]) cube([seam_w, 2*S, 1 + seam_d]);           // TOP (+Z)
    for (s = [-1, 1]) translate([-seam_w/2, s > 0 ? S/2 - seam_d : -S/2 - 1, -1]) cube([seam_w, seam_d + 1, S + 2]);  // BACK (+Y) / FRONT (-Y)
  }
}
module boss() {
  if (boss_h > 0) translate([LX - boss_w/2, -boss_w/2, shoulder_z]) cube([boss_w, boss_w, boss_h + eps]);
}
module bushing_cut() {
  translate([LX, 0, shoulder_z - eps]) cylinder(d = bushing_hole_d, h = panel_t + 1);
  if (switch_stl != "") at_switch() switch_model(0, false);
}
// Whole shell, one solid
module shell2() {
  difference() {
    union() {
      translate([LX, 0, 0]) shell_textured();
      translate([DX, 0, 0]) shell_textured();
      // fill the texture pockets on the two touching faces at x = 0
      translate([-texture_deep - 0.05, -S/2, 0]) cube([2*(texture_deep + 0.05), S, S]);
      boss();
      translate([LX, 0, 0]) mag_shell_add([], sw_bot);
      translate([DX, 0, 0]) mag_shell_add(trace_top, trace_bot);
    }
    // open the two cavities into one (keeps clear of the boss)
    translate([-join_x, -ci/2, lid_thickness - eps]) cube([2*join_x, ci, S - lid_thickness - top_thickness + eps]);
    // one long lid recess
    translate([-(S - lid_skin), -(S/2 - lid_skin), -1]) cube([2*S - 2*lid_skin, S - 2*lid_skin, lid_thickness + 1]);
    seam_groove();
    bushing_cut();
    trace_holes();
    translate([LX, 0, 0]) mag_shell_cut([], sw_bot);
    // room for the switch body: trims the tips of the switch cube's magnet-chamber supports (0.2 clearance)
    at_switch() translate([-body_x/2 - 0.2, -body_y/2 - 0.2, -body_z - 0.2]) cube([body_x + 0.4, body_y + 0.4, body_z + 0.2 - 0.01]);
    translate([DX, 0, 0]) mag_shell_cut(trace_top, trace_bot);
  }
}
// Color regions: both cubes carry the pattern; the space under the top takes the top color
module color_cubes() for (x = [LX, DX]) translate([x, 0, 0]) children();
module color_core() translate([-(S - wall), -ci/2, core_z]) cube([2*(S - wall), ci, S - top_thickness - core_z + eps]);
module reg_trace() translate([DX, 0, 0]) region_trace(trace_d);
module shell2_slot(k) {
  if (!trace_as_relief && k == trace_slot) intersection() { shell2(); reg_trace(); }
  if (k < len(base_slots)) difference() { color_part(k) shell2(); if (!trace_as_relief) reg_trace(); }
}

// ---------------------------------------------------------------------------
// The 2x1 lid: two cube lids joined by a plate across the seam; the plug walls facing the seam are removed
// ---------------------------------------------------------------------------
module lid2() {
  difference() {
    union() {
      translate([LX, 0, 0]) lid_textured();
      translate([DX, 0, 0]) lid_textured();
      translate([-fill_x, -lid_w/2, 0]) cube([2*fill_x, lid_w, lid_thickness]);
      // close the pry notches that faced the seam
      translate([-fill_x - 1.7, -2.2, 0]) cube([2*fill_x + 3.4, 4.4, lid_thickness]);
    }
    seam_groove(lid = true);
    translate([LX, 0, 0]) mag_lid_cut(sw_bot, sw_bot);
    translate([DX, 0, 0]) mag_lid_cut(trace_bot, trace_bot);
    // the two plug walls (and their beads) that faced the seam: the wall they clipped into is gone
    mid_x = S/2 - plug_o + plug_wall + bead_depth + 0.1;
    translate([-mid_x, -(plug_o - plug_wall) - eps, lid_thickness]) cube([2*mid_x, 2*(plug_o - plug_wall) + 2*eps, plug_height + 1]);
  }
}

// ---------------------------------------------------------------------------
// Assembly and print layout
// ---------------------------------------------------------------------------
module place_handle(throw, lift = 0) {
  at_toggle() translate([0, 0, pivot_z]) rotate([0, throw, 0]) translate([0, 0, handle_z0 - pivot_z + lift]) children();
}
module assembly2(dz = 0) {
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell2_slot(k);
  translate([0, 0, -dz]) color(slots[lid_slot][1]) render(convexity = 10) lid2();
  at_toggle() translate([0, 0, S + dz*0.6]) color(color_housing) render(convexity = 10) base_part();
  place_handle(show_throw, dz * 1.2) color(color_handle) render(convexity = 10) handle_part();
  if (show_switch) color("silver") at_switch() switch_model(show_throw);
  translate([DX, 0, 0]) color("#e8e8e8") mag_caps_placed(trace_top);
}
module place_shell2() translate([0, 0, S]) rotate([180, 0, 0]) children();
module place_lid2() translate([0, -(S + 8), 0]) children();
module place_base2() translate([-(S + 18), S + 8, base_h]) rotate([180, 0, 0]) children();
// handle prints with its closed top end on the bed, hole opening up (no bridge over the hole)
module place_handle2() translate([-(S + 18), -(S + 8), handle_len]) rotate([180, 0, 0]) children();

if (part == "assembled") assembly2(0);
else if (part == "exploded") assembly2(S * 0.9);
else if (part == "section") difference() { assembly2(0); translate([-2*S, -2*S, -2*S]) cube([4*S, 2*S, 6*S]); }
else if (part == "plate") {
  place_shell2() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell2_slot(k);
  place_lid2() color(slots[lid_slot][1]) render(convexity = 10) lid2();
  place_base2() color(color_housing) base_part();
  place_handle2() color(color_handle) handle_part();
  for (i = [0:1:len(trace_top) - 1]) translate([S + 4 + i * (mag_cap_w + 2), S + 8, 0]) color("#e8e8e8") mag_cap();
}
else if (part == "shell") shell2();
else if (part == "shell_color_1") place_shell2() shell2_slot(0);
else if (part == "shell_color_2") place_shell2() shell2_slot(1);
else if (part == "shell_color_3" && len(slots) > 2) place_shell2() shell2_slot(2);
else if (part == "shell_color_4" && len(slots) > 3) place_shell2() shell2_slot(3);
else if (part == "lid") place_lid2() lid2();
else if (part == "base") place_base2() base_part();
else if (part == "handle") place_handle2() handle_part();
else if (part == "magnet_cap") mag_cap();

module name_tags() if (show_names && $preview) for (n = NAMES) translate(n[1]) {
  color("red") sphere(d = $vpd / 150, $fn = 12);
  color("black") rotate($vpr) translate([$vpd / 120, $vpd / 120, $vpd / 60])
    linear_extrude(0.01) text(n[0], size = $vpd / 60, font = "Liberation Sans:style=Bold");
}
name_tags();
