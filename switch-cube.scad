// Sagan's Blocks: Switch cube: one cube with an MTS-102 mini toggle switch in its top, dressed with a round housing plate over
// the nut and a six-sided handle pressed onto the switch's metal lever.
//
// Frame: millimetres, same frame as the base cube. The switch bushing stands on the Z axis; the lever throws along X.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// The cube itself comes from the base block file in the same folder; a change there changes this block too.
include <base-cube.scad>

/* [Part to render] */
// What to render. "assembled" = colour preview, "exploded" = parts pulled apart, "section" = cut at y = 0 with the switch.
// The print parts come out in print orientation: shell_color_1/2 (block, flipped), lid, base (top down), handle (hole down).
part = "assembled"; // [assembled, exploded, section, plate, shell, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, base, handle]
// Show a grey stand-in of the switch in the assembled, exploded and section views (those views are never printed)
show_switch = true;
// Lever position in the assembled view, degrees toward +X (EAST); the real switch tilts about 12 each way
show_throw = 12; // [-12:1:12]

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

/* [Scan subtraction] */
// Path of a scanned switch STL to cut out of the block, base and handle (blank = use the datasheet stand-in)
switch_stl = "";
// Scan placement: the STL's origin goes on the bushing shoulder (top of the switch body), bushing along +Z
switch_stl_offset = [0, 0, 0];
// Scale the scan up a little for clearance
switch_stl_scale = 1.02; // [1:0.005:1.1]


/* [View] */
// Show the position names on the model (preview only; never exported)
show_names = false;

/* [Hidden] */
// Settings of the base block that this file fixes (everything else follows base-cube.scad):
cube_standalone = false;
magnet_top_corners = false;   // the cups would hit the switch
side_1_top = "none";          // the lever is there


/* [Hidden] */

panel_t = top_thickness + boss_h;
shoulder_z = S - panel_t;                    // top of the switch body
bush_top_z = shoulder_z + bushing_len;       // top of the bushing
base_h = bush_top_z - S - base_top_gap;      // the base stands on the block top
pivot_z = bush_top_z;                        // lever pivot taken at the bushing top
handle_z0 = pivot_z + lever_len - handle_hole_depth;   // handle bottom, measured along the lever
nut_ac = nut_af / cos(30);
below_space = shoulder_z - lid_thickness - body_z - lug_len;
conn_back = ci/2 - (conn_depth - wall);      // where the magnet connectors stop inside the cavity

function lever_d_at(h) = lever_root_d + (lever_tip_d - lever_root_d) * h / lever_len;

NAMES = [
  ["BUSHING_HOLE", [0, 0, S], "bushing hole, centre of the block's TOP (+Z) face"],
  ["BASE", [0, 0, S + base_h], "housing plate, centre of its TOP (+Z) face"],
  ["HANDLE_TIP", [0, 0, handle_z0 + handle_len], "top end of the handle (lever straight up)"],
];
echo(NAMES = NAMES);

assert(base_h >= nut_h + 0.6, "the base is too low to hide the nut: raise boss_h lower, or base_top_gap lower");
assert(below_space >= 0, str("switch lugs hit the lid by ", -below_space, " mm: lower boss_h"));
assert(body_x/2 < conn_back, "switch body hits the side connectors: check body_x");
assert(nut_ac + 2*nut_clear/cos(30) + 1.6 <= base_x - 0.7, "nut pocket breaks through the housing plate: enlarge base_x or lower nut_af");
assert(boss_w < 2*conn_back, "boss reaches the connector backs: lower boss_w");
assert(handle_hole_depth < handle_len - 1, "handle hole too deep for handle_len");
assert(handle_w >= lever_d_at(lever_len - handle_hole_depth) + 1.2, "handle walls around the lever are under 0.6 mm: raise handle_w or lower handle_hole_depth");
echo(str("Space under the switch lugs: ", below_space, " mm; base height ", base_h, " mm; handle top ", handle_z0 + handle_len, " mm above the bottom"));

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
module switch_shell_slot(k) {
  difference() {
    union() { shell_slot(k); if (k == top_slot) boss(); }
    bushing_cut();
  }
}
// The whole shell in one piece (for measuring; printing uses the per-colour bodies)
module switch_shell_all() difference() { union() { shell_textured(); boss(); } bushing_cut(); }

// ---------------------------------------------------------------------------
// The housing plate over the nut, bottom on the block's TOP (+Z) face
// ---------------------------------------------------------------------------
module base_part() {
  // round housing plate, a little narrower at the top
  difference() {
    cylinder(d1 = base_x, d2 = base_x - 1.5, h = base_h, $fn = 96);
    translate([0, 0, -1]) cylinder(d = bushing_hole_d, h = base_h + 2);
    translate([0, 0, -eps]) cylinder(d = nut_ac + 2*nut_clear/cos(30), h = nut_h + 0.3, $fn = 6);
    if (switch_stl != "") translate([0, 0, -S]) at_switch() switch_model(0);
  }
}

// ---------------------------------------------------------------------------
// The handle: six-sided sleeve, bottom end has the round hole for the lever
// ---------------------------------------------------------------------------
module handle_part() {
  hd0 = lever_d_at(lever_len - handle_hole_depth) + handle_hole_clear;   // at the handle's bottom end
  hd1 = lever_tip_d + handle_hole_clear;                                 // at the bottom of the hole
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
// Assembly and print layout
// ---------------------------------------------------------------------------
module place_handle(throw, lift = 0) {
  translate([0, 0, pivot_z]) rotate([0, throw, 0]) translate([0, 0, handle_z0 - pivot_z + lift]) children();
}
module switch_assembly(dz = 0) {
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) switch_shell_slot(k);
  translate([0, 0, -dz]) color(slots[lid_slot][1]) render(convexity = 10) lid_textured();
  translate([0, 0, S + dz*0.6]) color(color_housing) render(convexity = 10) base_part();
  place_handle(show_throw, dz * 1.2) color(color_handle) render(convexity = 10) handle_part();
  if (show_switch) color("silver") at_switch() switch_model(show_throw);
}
module place_base_print() translate([-(S + 8), 0, base_h]) rotate([180, 0, 0]) children();
// handle prints with its closed top end on the bed, hole opening up (no bridge over the hole)
module place_handle_print() translate([-(S + 8), S, handle_len]) rotate([180, 0, 0]) children();

if (part == "assembled") switch_assembly(0);
else if (part == "exploded") switch_assembly(S * 0.9);
else if (part == "section") difference() { switch_assembly(0); translate([-2*S, -2*S, -2*S]) cube([4*S, 2*S, 6*S]); }
else if (part == "plate") {
  place_shell() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) switch_shell_slot(k);
  place_lid() color(slots[lid_slot][1]) render(convexity = 10) lid_textured();
  place_base_print() color(color_housing) base_part();
  place_handle_print() color(color_handle) handle_part();
}
else if (part == "shell") switch_shell_all();
else if (part == "shell_color_1") place_shell() switch_shell_slot(0);
else if (part == "shell_color_2") place_shell() switch_shell_slot(1);
else if (part == "shell_color_3" && len(slots) > 2) place_shell() switch_shell_slot(2);
else if (part == "shell_color_4" && len(slots) > 3) place_shell() switch_shell_slot(3);
else if (part == "lid") place_lid() lid_textured();
else if (part == "base") place_base_print() base_part();
else if (part == "handle") place_handle_print() handle_part();

module name_tags() if (show_names && $preview) for (n = NAMES) translate(n[1]) {
  color("red") sphere(d = $vpd / 150, $fn = 12);
  color("black") rotate($vpr) translate([$vpd / 120, $vpd / 120, $vpd / 60])
    linear_extrude(0.01) text(n[0], size = $vpd / 60, font = "Liberation Sans:style=Bold");
}
name_tags();
