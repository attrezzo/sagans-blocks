// Sagan's Blocks: Battery case: a 4 x 3 block that holds a USB-C battery pack, with a USB-C opening, a flush switch slider,
// a connector output and a toggle switch on top. The pack positions below were measured on one specific pack; measure yours.
//
// Frame: millimetres. Origin = center of the BOTTOM (lid) face. LEFT/RIGHT = -X/+X, FRONT/BACK = -Y/+Y, TOP = +Z.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

include <base-cube.scad>
// The toggle switch with its housing plate and handle comes from switch-parts.scad in the same folder.
include <switch-parts.scad>

/* [Part to render] */
// What to render. Print parts come out in print orientation: shell_color_1/2 (flipped, load together), lid, base (housing plate), handle, slider, magnet_cap, and lamp_color_1/2 (load together) if you pick the lamp.
part = "assembled"; // [assembled, exploded, section, port_section, fit, plate, shell, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, base, handle, lamp_color_1, lamp_color_2, slider, magnet_cap]
// Show the scanned pack inside in the preview (preview only; no scan is included, so put your own beside this file)
show_pack = false;
// File name of the scan, beside this file
pack_stl = "pack_preview.stl";

/* [Block] */
// Block look (texture and colours)
block = "shoreline"; // [shoreline, cobblestone, power_cell, plasma_pool, rift_stone, chevron_stone, seed_stone, lantern_tile, fern_cap, scallop_cap, driftwood, facet_rock, ice_ledge, strata, star_glass, button_cap, boards, grassy_dirt, gray_cobblestone, dirt, molten_rock, ember_crust, cinder_rock, amber_ore, glow_crystal, moss_cinder, lichen_cinder, log, shard_ore, snowcap, sandstone, night_glass, mushroom, planks, red_dust_block]
// Cubes along X
cubes_x = 4; // [3:1:5]
// Cubes along Y
cubes_y = 3; // [2:1:4]
// (the groove between cubes, seam_w and seam_d, is set in settings.scad)

/* [Pack position] */
// Gap between the board and the inside of the TOP (+Z) (mm)
pack_top_gap = 0.6; // [0:0.1:2]
// Shift of the pack along Y from centred (mm, + = toward BACK)
pack_shift_y = 0; // [-6:0.1:6]

/* [USB opening] */
// USB-C socket centre on the pack, along Y, measured on the scan (mm from the scan's FRONT edge)
usb_scan_y = 11.89; // [0:0.01:40]
// USB-C socket centre on the pack, height in the scan (mm)
usb_scan_z = 12.05; // [0:0.01:16]
// USB-C receptacle shell width (spec 8.94 mm): the hole in the inner wall layer
usb_w = 8.94; // [8:0.01:10]
// USB-C receptacle shell height (spec 3.26 mm); the ends are full rounds
usb_h = 3.26; // [2.5:0.01:4]
// Clearance around the receptacle shell in that hole (mm per side)
usb_clear = 0.1; // [0:0.05:0.6]
// Relief for the plug's plastic body in the outer wall layer, along Y (mm; plug shell 8.25 + about 2 each side)
usb_plug_w = 12.4; // [9:0.1:16]
// Relief for the plug's plastic body, along Z (mm; plug shell 2.4 + about 2 each side)
usb_plug_h = 6.6; // [3.5:0.1:9]
// Corner radius of the relief (mm)
usb_plug_r = 2; // [0:0.1:3.3]

/* [Switch slider] */
// Knob centre along Y, measured on the scan (mm from the scan's FRONT edge)
knob_scan_y = 21.23; // [0:0.01:40]
// Knob centre height in the scan (mm)
knob_scan_z = 11.55; // [0:0.01:16]
// Knob size along Y (mm)
knob_y = 2; // [1:0.05:5]
// Knob size along Z (mm)
knob_z = 2; // [1:0.05:5]
// How far the knob sticks out from the board edge (mm)
knob_out = 1.9; // [0.5:0.05:4]
// Switch housing outline where it pokes past the board edge, on the scan: y from, y to (mm)
switch_house_y = [17.2, 23.95];
// Switch housing outline on the scan: z from, z to (mm)
switch_house_z = [9.7, 13.95];
// How far the housing pokes past the board edge (mm, scan)
switch_house_out = 0.9;
// Clearance around the housing (mm per side)
switch_house_clear = 0.25; // [0:0.05:0.6]
// Knob travel from one end to the other, along Y (mm; assumed)
knob_travel = 1.5; // [0.5:0.1:5]
// Which way the knob moves from where the scan shows it: -1 = toward FRONT (-Y, toward the USB), 1 = toward BACK (+Y)
knob_dir = -1; // [-1, 1]
// Slider face sits this far inside the RIGHT (+X) face (mm; 0 = exactly flush)
slider_recess = 0.2; // [0:0.05:1]
// Slider material over the knob tip (mm)
slider_cover = 0.8; // [0.4:0.1:2]
// Slider wall around the knob (mm)
slider_wall = 0.5; // [0.4:0.1:1.5]
// Socket clearance around the knob (mm per side)
slider_clear = 0.1; // [0:0.05:0.3]
// Slider face: reach toward FRONT (-Y) from the knob centre (mm)
slider_front = 1.6; // [1.2:0.1:6]
// Slider face: reach toward BACK (+Y) from the knob centre (mm)
slider_back = 4.5; // [1.2:0.1:8]
// Slider face height along Z (mm)
slider_h = 6; // [3:0.1:10]
// Clearance between the slider and its slot (mm per side)
slot_clear = 0.15; // [0.05:0.05:0.4]
// Finger grooves across the slider face
slider_grooves = 3; // [0:1:6]

/* [Inner wall at the ports] */
// Gap between the board edge and the inner wall layer (mm)
port_gap = 0.1; // [0:0.05:0.5]
// Inner wall layer: how far it reaches below the board top (mm, along Z)
port_plate_h = 9; // [6:0.1:16]

/* [Holding the pack] */
// Board mounting holes, centres in the scan (mm): x of the two columns
hole_scan_x = [6.6, 54.6];
// Board mounting holes, centres in the scan (mm): y of the two rows
hole_scan_y = [4.45, 36.15];
// Pins also in the two holes at the USB end (off: the snug USB hole holds that end, and the pack can swing in on it)
pins_near = false;
// Locating pin diameter at its root (the board holes measure about 4.6 on the scan)
pin_d = 4.0; // [2:0.1:4.4]
// Locating pin length below the inside of the TOP (+Z) (mm); the board is about 1.6 thick
pin_h = 2.0; // [0:0.1:3]
// Pin tip chamfer (mm), so the board swings on easily
pin_chamfer = 0.6; // [0:0.1:1.5]
// Lid pads under the cell: centres [x, y] in the block frame (mm)
pad_xy = [[-4, -6], [16, 0]];
// Height of the pad tops above the block bottom (mm); the cell bottom is at about 4.9 to 5.1
pad_top = 4.0; // [2.4:0.05:8]
// Pad size along X and Y (mm)
pad_size = 6; // [3:0.5:12]

/* [Step guard] */
// Walls around the pack, from the inside of the TOP (+Z) down to just above the lid. A foot on the block is carried by these walls and the lid to the floor, not by the pack.
pack_guard = false;
// Guard wall thickness (mm)
guard_wall = 1.6; // [1:0.2:3]
// Room between the guard walls and the pack (mm)
guard_clear = 0.8; // [0.3:0.1:2]
// Gap between the guard walls and the lid (mm)
guard_lid_gap = 0.3; // [0.1:0.05:1]
// Also a wall across the LEFT (-X) end of the pack (off: only the two long walls)
guard_end_wall = false;
// Opening in that end wall for the wires to OUT (mm)
guard_wire_gap = 12; // [4:1:30]

/* [Output connector] */
// OUT connector gender on the LEFT (-X) wall
out_gender = "female"; // [female, male]
// Which cube along Y carries OUT (0 = FRONT row)
out_row = 1; // [0:1:3]

/* [Top switch] */
// What stands on the TOP (+Z) near OUT: the toggle switch (print parts base and handle), a signal lamp, or nothing.
// square_switch = the same switch with a plain square plate and handle; square_lamp = a square post with a red head
power_top = "switch"; // [switch, lamp, square_switch, square_lamp, none]
// Switch distance in from the LEFT (-X) face (mm). The switch body hangs between the OUT connector and the pack.
toggle_in = 10.7; // [9:0.1:14]
// Show a grey stand-in of the switch in the preview views
show_switch = true;
// Switch position in the preview, degrees (the real switch tilts about 12 each way)
show_throw = 12; // [-12:1:12]

/* [Lamp] */
// Lamp on (a separate print that presses into a socket in the TOP (+Z))
lamp_on = true;   // (only used when power_top is a lamp)
// Lamp post diameter (mm)
lamp_w = 3; // [2:0.25:5]
// Post height above the block (mm)
lamp_post = 9.5; // [5:0.5:15]
// Lamp head height (mm)
lamp_head = 3; // [1.5:0.25:6]
// Peg that goes into the socket (mm)
lamp_peg = 2; // [1:0.1:2.2]
// Socket clearance around the peg (mm per side)
lamp_clear = 0.1; // [0:0.05:0.4]
// Colored skin around the signal core of the lamp (mm); the core runs from the peg bottom up into the head so the top glows
lamp_skin = 0.4; // [0:0.05:1.2]
// Round lamp only: how far its head stands out past the post (mm)
lamp_flare = 0.8; // [0:0.1:1.4]
// Lamp distance in from the LEFT (-X) face (mm, 10 = centre of the cube)
lamp_in = 10; // [3:0.5:17]

/* [Corner magnets] */
// Magnets in the outer corners (loose magnet chambers like the base blocks)
magnets = true;
// Top corners (open cups, a cap is glued on)
magnet_top = true;
// Bottom corners (closed by the lid)
magnet_bottom = false;   // off: the lid must open for the pack, so it cannot be glued to hold loose magnets

/* [Colours] */
// Slider color
color_slider = color_housing;

/* [View] */
// Show the position names on the model (preview only; never exported)
show_names = false;

/* [Hidden] */
// Settings of the base block that this file fixes (everything else follows base-cube.scad):
cube_standalone = false;
two_lids = false;   // this block has one lid; the base cube option must not leak in
red_dust_trail = false;    // no trail on this block (it would hollow the top of all twelve cubes)
assert(!two_lids, "battery-case.scad has one lid: leave two_lids off");
assert(!red_dust_trail, "battery-case.scad has no trail: leave red_dust_trail off");
if (magnets && magnet_bottom) echo("WARNING: bottom magnets are on. They sit loose behind the lid, which is not glued on this block because the pack must come out. Glue a cover over each, or turn magnet_bottom off.");
pry_notch = true;   // this lid has to come off again: the pack lives under it
corner_magnets = false;       // this file places the magnet pockets itself (see "Corner magnets" above)
boss_w = 10;                  // switch boss: narrower than on a cube, to stay clear of the OUT connector
magnet_texture = "keep";      // the pockets always keep magnet_wall under the deepest texture
side_1_top = "none"; side_2_north = "none"; side_3_east = "none"; side_4_south = "none"; side_5_west = "none"; lid_connector = "none";


/* [Hidden] */
NX = cubes_x; NY = cubes_y;
BX = NX * S; BY = NY * S;                      // block size along X and Y
function cx(i) = -BX/2 + S/2 + i*S;            // centre of cube column i
function cy(j) = -BY/2 + S/2 + j*S;            // centre of cube row j
seams_x = [for (i = [1:NX-1]) -BX/2 + i*S];
seams_y = [for (j = [1:NY-1]) -BY/2 + j*S];
in_x = BX/2 - wall; in_y = BY/2 - wall;        // inner wall faces
top_in = S - top_thickness;                    // inside face of the TOP (+Z)

// The scanned pack: moved back (-X) so the slider over the knob ends flush with the RIGHT (+X) face
scan_board_end = 58.5;                         // x of the board edge on the scan
scan_usb_face = 59.85;                         // x of the USB-C socket face on the scan
scan_y_mid = 20.19;                            // middle of the scan along Y
scan_board_top = 16.25;                        // top of the board on the scan
// Everything on the scan that pokes past the board edge toward the RIGHT (+X), apart from the knob: y and z ranges
scan_ports_y = [7.5, 24.2];
scan_ports_z = [9.45, 16.25];
slider_x1 = BX/2 - slider_recess;              // outside face of the slider
knob_tip_x = slider_x1 - slider_cover - slider_clear;
pdx = knob_tip_x - (scan_board_end + knob_out);
pdy = -scan_y_mid + pack_shift_y;
pdz = top_in - pack_top_gap - scan_board_top;
function from_scan(p) = [p[0] + pdx, p[1] + pdy, p[2] + pdz];

usb_c = from_scan([BX/2, usb_scan_y, usb_scan_z]);
usb_face_x = scan_usb_face + pdx;
knob_c = from_scan([0, knob_scan_y, knob_scan_z]);
house_x = scan_board_end + switch_house_out + pdx;          // switch housing face
board_x = scan_board_end + pdx;               // board edge
sw_lo = from_scan([0, switch_house_y[0], switch_house_z[0]]) - [0, switch_house_clear, switch_house_clear];
sw_hi = from_scan([0, switch_house_y[1], switch_house_z[1]]) + [0, switch_house_clear, switch_house_clear];

// Switch slider: a flush plate in a slot through the RIGHT (+X) wall, glued on the knob
slider_x0 = house_x + 0.2;                     // inside face of the slider, clear of the housing
slot_lo = knob_c.y - slider_front - slot_clear + min(0, knob_dir * knob_travel);
slot_hi = knob_c.y + slider_back + slot_clear + max(0, knob_dir * knob_travel);
slot_zh = slider_h/2 + slot_clear;
// Inner wall layer at the ports: from just off the board edge to the USB-C socket face, around the openings
plate_x0 = board_x + port_gap;
plate_y = [min(usb_c.y - usb_plug_w/2, slot_lo, sw_lo.y) - 1, max(usb_c.y + usb_plug_w/2, slot_hi, sw_hi.y) + 1];
plate_z0 = top_in - port_plate_h;

out_c = [-BX/2, cy(out_row), ew_center_z];
lamp_c = [-BX/2 + lamp_in, cy(out_row), S];
function switch_square() = power_top == "square_switch";
lamp_square = power_top == "square_lamp";
toggle_on = power_top == "switch" || switch_square();
color_plate = switch_square() ? "#7f7f7f" : color_housing;
color_grip = switch_square() || lamp_square ? "#9c7a4a" : color_handle;
color_glow = lamp_square ? color_trail : color_signal;
lamp_show = (power_top == "lamp" || lamp_square) && lamp_on;
toggle_c = [-BX/2 + toggle_in, cy(out_row)];
// the switch pieces are drawn with the throw along X; here the throw runs along Y (FRONT/BACK), the switch body's short side along X
module at_toggle() translate([toggle_c.x, toggle_c.y, 0]) rotate([0, 0, 90]) children();
assert(!toggle_on || toggle_c.x - body_y/2 >= -BX/2 + wall + conn_depth + 0.5, "switch: the switch body hits the OUT connector, raise toggle_in");
assert(!toggle_on || toggle_c.x + body_y/2 <= pdx - 0.5, "switch: the switch body hits the pack, lower toggle_in");
pins = [for (x = pins_near ? hole_scan_x : [hole_scan_x[0]], y = hole_scan_y) from_scan([x, y, 0])];

NAMES = [
  ["USB", [BX/2, usb_c.y, usb_c.z], "USB-C opening, RIGHT (+X) wall"],
  ["SWITCH", [slider_x1, knob_c.y, knob_c.z], "switch slider face, flush in the RIGHT (+X) wall"],
  ["OUT", out_c, "female output connector hole, LEFT (-X) wall"],
  ["LAMP", lamp_c + [0, 0, lamp_post + lamp_head], "top of the signal lamp"],
  ["PIN1", [pins[0].x, pins[0].y, top_in], "locating pin, FRONT-LEFT (-Y, -X) board hole"],
];
echo(NAMES = NAMES);

assert(BX/2 - in_x <= wall + eps, "");
assert(slider_front >= knob_y/2 + slider_clear + 0.4, "slider_front leaves under 0.4 beside the knob: raise slider_front");
assert(slider_back >= knob_y/2 + slider_clear + 0.4, "slider_back leaves under 0.4 beside the knob: raise slider_back");
assert(slider_x1 - slider_x0 > slider_cover + 0.3, "no room for the slider socket: lower slider_cover or slider_recess");
assert(usb_face_x > plate_x0 + 0.4, "the inner wall layer is under 0.4 thick: lower port_gap");
assert(usb_face_x < in_x + 1.6, "the USB relief leaves under 0.6 of the outer wall: check slider_recess / slider_cover");
assert(lamp_w + 2*lamp_clear < S - 4, "lamp too wide");
echo(str("USB recess and slider slot: ", slot_lo - (usb_c.y + usb_plug_w/2) <= 0 ? str("they merge (overlap ", (usb_c.y + usb_plug_w/2) - slot_lo, ")") : str("web between them ", slot_lo - (usb_c.y + usb_plug_w/2))));
echo(str("Pack offset from scan: ", [pdx, pdy, pdz], "; USB-C face at x ", usb_face_x, " (", BX/2 - usb_face_x, " inside the outside face); knob tip at x ", knob_tip_x,
  "; slider ", slider_x0, "..", slider_x1, "; slot y ", slot_lo, "..", slot_hi, "; inner layer x ", plate_x0, "..", usb_face_x, " (", usb_face_x - plate_x0, " thick) y ", plate_y, " z ", plate_z0, "..", top_in));

// Corner magnets: a chamber at every cube corner that lies on the outside of the block. A block corner touches two outside walls and uses the cube code as is; an edge corner touches one
// outside wall and a seam, so it gets its own walls on the seam side (edge_add / edge_lid_cut below).
// Corner kinds in each cube's own frame: "corner" (two outside walls), "x" (outside wall on X), "y" (outside wall on Y)
function corner_kind(i, j, sx, sy) = let(ox = sx < 0 ? i == 0 : i == NX-1, oy = sy < 0 ? j == 0 : j == NY-1)
  ox && oy ? "corner" : ox ? "x" : oy ? "y" : "none";
// Block-frame boxes the chambers must stay clear of: the USB recess, slider slot and inner relief, the OUT connector body
function mag_box(i, j, c) = let(p = [cx(i), cy(j)], lo = mag_edge_a0 - mag_d - 0.3, hi = S/2,
    xs = [p.x + c[0]*lo, p.x + c[0]*hi], ys = [p.y + c[1]*lo, p.y + c[1]*hi],
    zs = c[2] > 0 ? [mag_zc - mag_stub - 0.3, S] : [0, mag_zf + mag_w])
  [[min(xs), min(ys), zs[0]], [max(xs), max(ys), zs[1]]];
function boxes_hit(A, B) = A[0].x < B[1].x && B[0].x < A[1].x && A[0].y < B[1].y && B[0].y < A[1].y && A[0].z < B[1].z && B[0].z < A[1].z;
keep_out = [
  [[plate_x0 - 0.6, plate_y[0] - 0.6, plate_z0 - 1], [BX/2, plate_y[1] + 0.6, S]],   // inner wall layer, USB, slider slot
  [[pdx, pdy - 0.5, S/2 + 0.8], [board_x + 0.3, pdy + 40.9, S]],                      // the pack (board and cell): no top pocket over it
  if (power_top == "switch" || power_top == "square_switch") [[-BX/2 + toggle_in - body_y/2 - 1.2, cy(out_row) - body_x/2 - 1, lid_thickness], [-BX/2 + toggle_in + body_y/2 + 1.2, cy(out_row) + body_x/2 + 1, S]],   // the switch
  [[-BX/2, out_c.y - conn_length/2 - 1.5, out_c.z - conn_length/2 - 1.5], [-BX/2 + wall + conn_depth + 1, out_c.y + conn_length/2 + 1.5, out_c.z + conn_length/2 + 1.5]]  // OUT
];
function mag_ok(i, j, c) = len([for (k = keep_out) if (boxes_hit(mag_box(i, j, c), k)) 1]) == 0;
function mag_list(i, j, z, kind) = [for (sx = [-1, 1], sy = [-1, 1])
  let(c = [sx, sy, z]) if (corner_kind(i, j, sx, sy) == kind && mag_ok(i, j, c)) c];
function mag_on(z) = magnets && (z > 0 ? magnet_top : magnet_bottom);
function mtop(i, j) = mag_on(1) ? mag_list(i, j, 1, "corner") : [];
function mbot(i, j) = mag_on(-1) ? mag_list(i, j, -1, "corner") : [];
function etop(i, j, k) = mag_on(1) ? mag_list(i, j, 1, k) : [];
function ebot(i, j, k) = mag_on(-1) ? mag_list(i, j, -1, k) : [];
module per_cube() for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) children();
n_top = len([for (i = [0:NX-1], j = [0:NY-1], k = ["corner", "x", "y"], c = mag_on(1) ? mag_list(i, j, 1, k) : []) 1]);
n_bot = len([for (i = [0:NX-1], j = [0:NY-1], k = ["corner", "x", "y"], c = mag_on(-1) ? mag_list(i, j, -1, k) : []) 1]);
n_skip = len([for (i = [0:NX-1], j = [0:NY-1], k = ["corner", "x", "y"], z = [1, -1], sx = [-1, 1], sy = [-1, 1])
  if (mag_on(z) && corner_kind(i, j, sx, sy) == k && !mag_ok(i, j, [sx, sy, z])) 1]);
n_caps = n_top;
echo(str("Corner magnets: ", n_top, " top (caps to print), ", n_bot, " bottom; ", n_skip, " skipped (USB recess, slider slot or OUT)"));

// Edge pockets (one outside wall, a seam on the other side) come from the base block: edge_add, edge_cut, edge_lid_cut.
// OUT connector face (same slant rule as the cubes: female "/", male "\")
out_face = ["west", true, out_c, long_axis([0,-1,0], [0,0,1], gender_tilt(out_gender)), [1,0,0]];

module seam_grooves(lid = false) {
  for (x = seams_x) {
    if (lid) translate([x - seam_w/2, -BY, -1]) cube([seam_w, 2*BY, 1 + seam_d]);
    else {
      translate([x - seam_w/2, -BY, S - seam_d]) cube([seam_w, 2*BY, 1 + seam_d]);
      for (s = [-1, 1]) translate([x - seam_w/2, s > 0 ? BY/2 - seam_d : -BY/2 - 1, -1]) cube([seam_w, seam_d + 1, S + 2]);
    }
  }
  for (y = seams_y) {
    if (lid) translate([-BX, y - seam_w/2, -1]) cube([2*BX, seam_w, 1 + seam_d]);
    else {
      translate([-BX, y - seam_w/2, S - seam_d]) cube([2*BX, seam_w, 1 + seam_d]);
      for (s = [-1, 1]) translate([s > 0 ? BX/2 - seam_d : -BX/2 - 1, y - seam_w/2, -1]) cube([seam_d + 1, seam_w, S + 2]);
    }
  }
}
module rrect(w, h, r) if (r > 0) offset(r) offset(-r) square([w, h], center = true); else square([w, h], center = true);
module usb_at() translate([0, usb_c.y, usb_c.z]) rotate([0, 90, 0]) rotate([0, 0, 90]) children();
module port_plate() translate([plate_x0, plate_y[0], plate_z0]) cube([in_x - plate_x0 + eps, plate_y[1] - plate_y[0], port_plate_h + eps]);
module port_cuts() {
  // outer layer: relief for the plug's plastic body, from the outside face in to the socket face
  translate([usb_face_x, 0, 0]) usb_at() linear_extrude(BX/2 - usb_face_x + 1) rrect(usb_plug_w, usb_plug_h, min(usb_plug_r, usb_plug_h/2 - 0.001));
  // inner layer: the USB-C receptacle hole (spec outline, round ends) plus clearance
  translate([plate_x0 - 1, 0, 0]) usb_at() linear_extrude(usb_face_x - plate_x0 + 1 + eps)
    rrect(usb_w + 2*usb_clear, usb_h + 2*usb_clear, usb_h/2 + usb_clear - 0.001);
  // inner layer: the switch housing
  translate([plate_x0 - 1, sw_lo.y, sw_lo.z]) cube([usb_face_x - plate_x0 + 1 + eps, sw_hi.y - sw_lo.y, sw_hi.z - sw_lo.z]);
  // slider slot: the slider plate plus its travel, through both layers
  translate([plate_x0 - 1, slot_lo, knob_c.z - slot_zh]) cube([BX/2 - plate_x0 + 2, slot_hi - slot_lo, 2*slot_zh]);
}
lamp_sock = min(lamp_peg, top_thickness - 0.8);   // depth of the lamp socket
module lamp_socket() if (lamp_show) {
  w = lamp_w + 2*lamp_clear;
  // closed below: a floor stays under the peg, so the lamp cannot be pushed into the case. Glue the lamp in.
  if (lamp_square) translate([lamp_c.x - w/2, lamp_c.y - w/2, S - lamp_sock]) cube([w, w, lamp_sock + 1]);
  else translate([lamp_c.x, lamp_c.y, S - lamp_sock]) cylinder(d = w, h = lamp_sock + 1);
}
// Walls around the pack that carry a step from the TOP (+Z) to the lid (they stand straight up when printing)
guard_y0 = pdy - 0.5 - guard_clear;            // pack edges with clearance
guard_y1 = pdy + 40.9 + guard_clear;
guard_x0 = pdx - guard_clear;
module pack_guard_walls() if (pack_guard) {
  z0 = lid_thickness + guard_lid_gap; h = top_in - z0 + eps;
  gx = -in_x + plug_clearance + plug_wall + bead_depth + 0.6;     // clear of the lid's clip wall along the LEFT (-X) wall
  for (y = [guard_y0 - guard_wall, guard_y1]) translate([gx, y, z0]) cube([board_x - 1 - gx, guard_wall, h]);
  if (guard_end_wall) for (s = [-1, 1]) translate([guard_x0 - guard_wall, s > 0 ? guard_wire_gap/2 : guard_y0 - eps, z0])
    cube([guard_wall, (s > 0 ? guard_y1 + eps : -guard_wire_gap/2) - (s > 0 ? guard_wire_gap/2 : guard_y0 - eps), h]);
}
module pins_add() for (p = pins) translate([p.x, p.y, top_in - pin_h]) {
  // shoulder: the board rests on it, pack_top_gap below the TOP (+Z), so a bending top does not press on the board
  if (pack_top_gap > 0) translate([0, 0, pin_h - pack_top_gap]) cylinder(d = pin_d + 2.4, h = pack_top_gap + eps, $fn = 40);
  cylinder(d1 = pin_d - 2*pin_chamfer, d2 = pin_d, h = pin_chamfer + eps, $fn = 40);
  translate([0, 0, pin_chamfer]) cylinder(d = pin_d, h = pin_h - pin_chamfer + eps, $fn = 40);
}

// The whole shell, one solid. The magnet chambers are added after the cavity is cut (as in the cube code), so the cavity
// does not wipe them out.
module shell4() {
  difference() {
    union() {
      difference() {
        union() {
          per_cube() shell_textured();
          // fill the texture pockets on touching faces
          for (x = seams_x) translate([x - texture_deep - 0.05, -BY/2, 0]) cube([2*(texture_deep + 0.05), BY, S]);
          for (y = seams_y) translate([-BX/2, y - texture_deep - 0.05, 0]) cube([BX, 2*(texture_deep + 0.05), S]);
        }
        // one open cavity and one lid recess
        translate([-in_x, -in_y, lid_thickness - eps]) cube([2*in_x, 2*in_y, S - lid_thickness - top_thickness + eps]);
        translate([-(BX/2 - lid_skin), -(BY/2 - lid_skin), -1]) cube([BX - 2*lid_skin, BY - 2*lid_skin, lid_thickness + 1]);
      }
      for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
        mag_shell_add(mtop(i, j), mbot(i, j));
        for (k = ["x", "y"]) edge_add(k, etop(i, j, k), ebot(i, j, k));
      }
      port_plate();
      pack_guard_walls();
      if (toggle_on) at_toggle() boss();
    }
    seam_grooves();
    port_cuts();
    at_face(out_face) conn_slot_local(wall);
    lamp_socket();
    if (toggle_on) at_toggle() bushing_cut();
    for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
      mag_shell_cut(mtop(i, j), mbot(i, j));
      for (k = ["x", "y"]) edge_cut(k, etop(i, j, k), ebot(i, j, k));
    }
  }
  // the pins grow from the inside of the TOP (+Z)
  pins_add();
}
// Color regions: every cube carries the pattern; the space under the top (magnet cups, pins) takes the top color
module color_cubes() per_cube() children();
module color_core() translate([-in_x + hair, -in_y + hair, core_z]) cube([2*in_x - 2*hair, 2*in_y - 2*hair, S - top_thickness - core_z + eps]);
module shell4_slot(k) { if (k < len(base_slots)) color_part(k) shell4(); }

// The lid: one cube lid per cube, joined; the plug walls inside the block are removed (nothing to clip into)
module lid4() {
  fill = (S - lid_w) / 2 + eps;
  mid = S/2 - plug_o + plug_wall + bead_depth + 0.1;
  difference() {
    union() {
      per_cube() lid_textured();
      for (x = seams_x) translate([x - fill, -(BY/2 - lid_skin - lid_clearance), 0]) cube([2*fill, BY - 2*(lid_skin + lid_clearance), lid_thickness]);
      for (y = seams_y) translate([-(BX/2 - lid_skin - lid_clearance), y - fill, 0]) cube([BX - 2*(lid_skin + lid_clearance), 2*fill, lid_thickness]);
      // close the pry notches that faced a seam
      for (x = seams_x, j = [0:NY-1]) translate([x - fill - 1.7, cy(j) - 2.2, 0]) cube([2*fill + 3.4, 4.4, lid_thickness]);
      for (y = seams_y, i = [0:NX-1]) translate([cx(i) - 2.2, y - fill - 1.7, 0]) cube([4.4, 2*fill + 3.4, lid_thickness]);
      // pads under the cell
      for (p = pad_xy) translate([p[0] - pad_size/2, p[1] - pad_size/2, lid_thickness - eps]) cube([pad_size, pad_size, pad_top - lid_thickness + eps]);
    }
    seam_grooves(lid = true);
    for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
      mag_lid_cut(mbot(i, j), mbot(i, j));
      for (k = ["x", "y"]) edge_lid_cut(k, ebot(i, j, k));
    }
    // plug walls facing a seam
    for (x = seams_x) translate([x - mid, -(BY/2 - S/2 + plug_o - plug_wall) - eps, lid_thickness]) cube([2*mid, BY - S + 2*(plug_o - plug_wall) + 2*eps, plug_height + 1]);
    for (y = seams_y) translate([-(BX/2 - S/2 + plug_o - plug_wall) - eps, y - mid, lid_thickness]) cube([BX - S + 2*(plug_o - plug_wall) + 2*eps, 2*mid, plug_height + 1]);
  }
}

// Square lamp: a square post with a square head on top, same peg and core
module square_lamp_body(k) {
  c = lamp_w - 2*lamp_skin;
  if (k == 0) difference() {
    translate([-lamp_w/2, -lamp_w/2, -lamp_peg]) cube([lamp_w, lamp_w, lamp_peg + lamp_post]);
    if (lamp_skin > 0) translate([-c/2, -c/2, -lamp_peg - 1]) cube([c, c, lamp_peg + lamp_post + 2]);
  } else {
    if (lamp_skin > 0) translate([-c/2, -c/2, -lamp_peg]) cube([c, c, lamp_peg + lamp_post + eps]);
    translate([-lamp_w/2, -lamp_w/2, lamp_post]) cube([lamp_w, lamp_w, lamp_head]);
  }
}
// Both lamps stand on their peg (print them as they stand)
module lamp_body(k) { if (lamp_square) square_lamp_body(k); else round_lamp_body(k); }
// Round lamp: a round post with a flared head
module round_lamp_body(k) {
  c = lamp_w - 2*lamp_skin;                    // signal core diameter
  f = min(lamp_flare, lamp_head / 3);
  if (k == 0) difference() {                     // the post: a skin around the core
    translate([0, 0, -lamp_peg]) cylinder(d = lamp_w, h = lamp_peg + lamp_post);
    if (lamp_skin > 0) translate([0, 0, -lamp_peg - 1]) cylinder(d = c, h = lamp_peg + lamp_post + 2);
  } else {                                       // the core, bottom to top, and the head (45 degrees out, 45 degrees in)
    if (lamp_skin > 0) translate([0, 0, -lamp_peg]) cylinder(d = c, h = lamp_peg + lamp_post + eps);
    translate([0, 0, lamp_post]) {
      cylinder(d1 = lamp_w, d2 = lamp_w + 2*f, h = f + eps);
      translate([0, 0, f]) cylinder(d = lamp_w + 2*f, h = lamp_head - 2*f + eps);
      translate([0, 0, lamp_head - f]) cylinder(d1 = lamp_w + 2*f, d2 = lamp_w, h = f);
    }
  }
}
// Slider in place, knob-centred frame (y, z from the knob centre; x in the block frame). Prints with its face on the bed.
module slider_part() {
  difference() {
    translate([slider_x0, -slider_front, -slider_h/2]) cube([slider_x1 - slider_x0, slider_front + slider_back, slider_h]);
    // finger grooves across the face (along Z), cut in so the face stays flat
    if (slider_grooves > 0) for (k = [0:slider_grooves-1]) {
      yk = -slider_front + (k + 0.5) * (slider_front + slider_back) / slider_grooves;
      translate([slider_x1, yk, -slider_h/2 - 1]) rotate([0, 0, 45]) translate([-0.5, -0.5, 0]) cube([1, 1, slider_h + 2]);
    }
    // socket for the knob
    translate([slider_x0 - 1, -(knob_y/2 + slider_clear), -(knob_z/2 + slider_clear)])
      cube([knob_tip_x + slider_clear - slider_x0 + 1, knob_y + 2*slider_clear, knob_z + 2*slider_clear]);
  }
}
module at_knob() translate([0, knob_c.y, knob_c.z]) children();

module scan_pack() translate([pdx, pdy, pdz]) import(pack_stl);

module assembly4(dz = 0) {
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell4_slot(k);
  translate([0, 0, -dz]) color(slots[lid_slot][1]) render(convexity = 10) lid4();
  if (lamp_show) translate([lamp_c.x, lamp_c.y, S + lamp_peg - lamp_sock + dz*0.6]) {
    color(color_grip) lamp_body(0); color(color_glow) lamp_body(1);
  }
  if (toggle_on) at_toggle() {
    translate([0, 0, S + dz*0.6]) color(color_plate) render(convexity = 10) base_part();
    place_handle(show_throw, dz * 1.2) color(color_grip) render(convexity = 10) handle_part();
    if (show_switch) color("silver") at_switch() switch_model(show_throw);
  }
  translate([dz * 0.6, 0, 0]) at_knob() color(color_slider) slider_part();
  for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), dz*0.4]) color("#e8e8e8") { mag_caps_placed(mtop(i, j)); for (k = ["x", "y"]) edge_caps_placed(k, etop(i, j, k)); }
  if (show_pack && $preview) color("silver", 0.6) scan_pack();
}
// removes everything in FRONT of the switch nub (for the "fit" view)
module cutter() translate([-BX, -BY, -30]) cube([2*BX, BY + knob_c.y, S + 60]);
module place_shell4() translate([0, 0, S]) rotate([180, 0, 0]) children();
module place_lid4() translate([0, -(BY + 8), 0]) children();
module place_lamp4() translate([BX/2 + 10, BY/2 + 8, lamp_peg]) children();
// base prints top down, handle with its closed end on the bed (hole opening up)
module place_base4() translate([BX/2 + 14, BY/2 + 12, base_h]) rotate([180, 0, 0]) children();
module place_handle4() translate([BX/2 + 30, BY/2 + 12, handle_len]) rotate([180, 0, 0]) children();
// slider prints with its outside face on the bed: +X (outside) turned to -Z
module place_slider4() translate([BX/2 + 20, BY/2 + 8, 0]) rotate([0, 90, 0]) children();

if (part == "assembled") assembly4(0);
else if (part == "exploded") assembly4(S * 0.9);
else if (part == "section") render(convexity = 10) difference() { assembly4(0); translate([-2*BX, 0, -2*S]) cube([4*BX, 2*BY, 6*S]); }
else if (part == "port_section") render(convexity = 10) difference() { assembly4(0); translate([-2*BX, knob_c.y, -2*S]) cube([4*BX, 2*BY, 6*S]); }
else if (part == "fit") {   // the pack in place; the block and lid cut open through the switch nub (FRONT part removed), the pack whole
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) difference() { shell4_slot(k); cutter(); }
  color(slots[lid_slot][1]) render(convexity = 10) difference() { lid4(); cutter(); }
  difference() { at_knob() color(color_slider) slider_part(); cutter(); }
  if ($preview) color("silver") scan_pack();
}
else if (part == "plate") {
  place_shell4() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell4_slot(k);
  place_lid4() color(slots[lid_slot][1]) render(convexity = 10) lid4();
  if (lamp_show) place_lamp4() { color(color_grip) lamp_body(0); color(color_glow) lamp_body(1); }
  if (toggle_on) { place_base4() color(color_plate) base_part(); place_handle4() color(color_grip) handle_part(); }
  place_slider4() translate([-slider_x1, 0, 0]) color(color_slider) slider_part();
  for (k = [0:1:n_caps - 1]) translate([BX/2 + 6 + (k % 4) * (mag_cap_w + 2), -BY/2 + floor(k / 4) * (mag_cap_w + 2), 0]) color("#e8e8e8") mag_cap();
}
else if (part == "shell") render(convexity = 10) shell4();
else if (part == "shell_color_1") place_shell4() render(convexity = 10) shell4_slot(0);
else for (k = [2:4]) if (part == str("shell_color_", k)) place_shell4() render(convexity = 10) shell4_slot(k - 1);
if (part == "lid") place_lid4() render(convexity = 10) lid4();
else if (part == "base") { if (toggle_on) place_base4() base_part(); }
else if (part == "handle") { if (toggle_on) place_handle4() handle_part(); }
else if (part == "lamp_color_1") { if (lamp_show) place_lamp4() lamp_body(0); }
else if (part == "lamp_color_2") { if (lamp_show) place_lamp4() lamp_body(1); }
else if (part == "slider") place_slider4() translate([-slider_x1, 0, 0]) slider_part();
else if (part == "magnet_cap") mag_cap();

module name_tags() if (show_names && $preview) for (n = NAMES) translate(n[1]) {
  color("red") sphere(d = $vpd / 150, $fn = 12);
  color("black") rotate($vpr) translate([$vpd / 120, $vpd / 120, $vpd / 60])
    linear_extrude(0.01) text(n[0], size = $vpd / 60, font = "Liberation Sans:style=Bold");
}
name_tags();
