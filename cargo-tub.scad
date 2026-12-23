// Sagan's Blocks: Cargo tub: an open rail wagon body that clips over a small Z-scale power chassis and carries one cube.
//
// Frame: millimetres. Origin = on the rail top, centered under the tub. X = along the track, Y = across it, Z = up.
// Print it upside down (rim on the bed). The cut-out in chassis_cut.stl is a ROUGH one, from a quick
// scan of one specific chassis. Expect to sand or adjust the fit; a better cut-out is planned.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// The cube size comes from the settings of the whole set
include <settings.scad>

/* [Chassis (measure yours)] */
// Chassis length along X, couplers removed
chassis_l = 40.21;   // [20:0.01:70]
// Chassis width along Y
chassis_w = 11.4;    // [8:0.1:16]
// Chassis top above the rail top, along Z
chassis_h = 14.3;    // [12:0.01:17]
// Clearance around the chassis, each side (X and Y)
fit_clear = 0.3;     // [0:0.05:1]
// Gap between chassis top and the tub deck, along Z
top_gap = 0.2;       // [0:0.05:1]
// Room for the chassis wheels to swivel: the cut-out is cut wider below this height above the rail top, along Z
swing_top = 6;       // [0:0.1:8]
// ... and this much wider in total along Y (half each side)
swing_wide = 6.4;    // [0:0.1:10]
// Depth of the chassis pocket, from the tub's bottom edge up to the deck, along Z
chassis_pocket_h = 10.5; // [6:0.1:16]
/* [Tub] */
// Side wall thickness, FRONT (-Y) and BACK (+Y) sides
wall_t = 2.0;        // [1.2:0.1:4]
// End wall thickness, LEFT (-X) and RIGHT (+X) ends (thin to keep the tub short)
end_t = 1.2;         // [0.8:0.1:4]
// Deck thickness under the tub (between chassis and cube), along Z
deck_t = 2.4;        // [1.2:0.1:5]
// Clearance around the cube, each side
cube_clear = 0.5;    // [0:0.05:1]
// Depth of the square pocket the cube sits in, along Z
pocket_depth = 0.8;  // [0:0.1:2]
// Wall height above the cube's seat, along Z
wall_h = 10;         // [4:0.5:10]
/* [Locating ribs] */
// Ribs inside the skirt that touch the chassis sides
rib_on = true;
// Rib positions along X
rib_x = [-17, 0, 17];
// Rib thickness along X
rib_t = 1.2;         // [0.8:0.1:3]
// Rib height down from the deck, along Z
rib_h = 6;           // [2:0.5:12]
/* [Decoration] */
// "planks" = plank walls with straps and round spoked wheels, "plates" = metal plates and wheels built from squares
style = "planks"; // [planks, plates]
// Fake wheels on the FRONT (-Y) and BACK (+Y) sides
wheels = true;
// Fake wheel diameter
wheel_d = 9.8;       // [5:0.1:14]
// How far a fake wheel stands out from the side, along Y
wheel_out = 1.0;     // [0.4:0.1:2]
// Track height, table to rail top along Z
track_h = 5;         // [0:0.1:8]
// Least gap between the fake wheel bottoms and the table, along Z
table_gap = 1;       // [1:0.1:4]
// Most the fake wheels may hang below the skirt's bottom edge, along Z
wheel_drop = 3.5;    // [0:0.1:3.5]
// Track roadbed width along Y; the wheel tabs must stay outside it
roadbed_w = 16.3;    // [10:0.1:24]
// Fake wheel centres, distance from the tub middle along X
wheel_x = 12.5;      // [5:0.5:26]
// Depth of the cut-in plank grooves and rivets
tex_d = 0.35;        // [0.1:0.05:0.6]
// Plates only: size of the squares
plate_square = 2.2;  // [1:0.1:4]
// Number of planks up the sides
planks = 6;          // [3:1:9]
// Width of the grooves between the planks, along Z
plank_gap = 0.7;     // [0.4:0.1:1.5]
// Width of the upright straps over the planks
strap_w = 3;         // [2:0.5:6]
// Rim flare: how far the lip stands out round the top, each side
flare_out = 0.8;     // [0:0.1:2]
// Rim flare: height of the lip along Z
flare_h = 2.0;       // [1:0.1:4]
/* [Chassis STL] */
// Chassis cut-out cut from the solid tub ("" = none); keep it beside this file. chassis_cut.stl is made from a scan:
// lined up with X along the track, top up, centred, with 0.3 clearance round the sides, 0.2 over the top, and open
// straight down to below the tub (room for the wheels). Same frame as this tub.
chassis_stl = "chassis_cut.stl";
// Move the chassis STL by this much (x, y, z) before it is cut out
chassis_stl_offset = [0, 0, 0];
/* [Fit on the chassis] */
// Press-fit ribs on the pocket walls (both sides): how far they push into the chassis surface
press = 0.1;         // [0:0.05:0.4]
// Press-fit rib positions along X (clear of the clip and the notch; x +20 = rear)
press_x = [-15, 1.5, 15.5];
// Press-fit rib width along X
press_w = 1.2;       // [0.6:0.1:3]
// Snap clips at the notches (x -5.4 to -3.3, 23 from the rear, both sides): a spring finger with a tapered key that
// wedges into the notch and a barb that snaps under the chassis side's bulge (z about 7.5)
notch_clip = true;
// How far the key presses into the notch floor, along Y
clip_press = 0.1;    // [0:0.05:0.4]
// How far the barb tip reaches in under the bulge (the bulge stands 5.55 to 5.59 out from the centre line)
clip_catch = 0.35;   // [0:0.05:0.6]
// Spring finger thickness, along Y
clip_finger_t = 1.0; // [0.6:0.1:2]
// Gap behind and beside the spring finger so it can flex out over the bulge
clip_gap = 0.5;      // [0.3:0.1:1]
// Extra room beside the clip (x 6.75 to 11.75, both sides) so it can flex
clip_relief = 0.4;   // [0:0.1:1]
// Show a scanned chassis (see-through) in the pocket, preview only; no scan is included, so put your own chassis_scan_view.stl beside this file
show_chassis = false;
/* [View] */
// solid = the tub with the scan pocket, wheels down; print = the same, turned over with its rim on the bed; fit = the tub cut in half at y 0 to inspect the fit (not for printing);
// shell = the hollow version on the
// estimated chassis; scene = solid tub with a ghost chassis, cube and rails (picture only)
part = "solid";      // [solid, print, fit, shell, scene]
// Colour of the tub in the scene picture
scene_color = "#7a7a7a";
// Show the position names on the model (preview only; never exported)
show_names = false;
/* [Hidden] */
$fn = 64;
eps = 0.01;

cav_l = chassis_l + 2 * fit_clear;
cav_w = chassis_w + 2 * fit_clear;
pocket_w = cube_size + 2 * cube_clear;
L = cav_l + 2 * end_t;
W = max(pocket_w + 2 * wall_t, cav_w + 2 * wall_t);
deck_z = chassis_h + top_gap;              // underside of the deck
rail_gap = deck_z - chassis_pocket_h;      // tub bottom edge above the rail top
swing_z = swing_top;                       // below this the cut-out is swing_wide wider
scan_roof = 15.61;                         // cut-out roof in the scan's own frame (chassis_cut.stl, the scan view, the notch data)
scan_dz = deck_z - scan_roof;              // the scan frame is moved down by this to put the roof at deck_z
seat_z = deck_z + deck_t - pocket_depth;   // where the cube's bottom sits
tub_z = deck_z + deck_t;                   // tub floor
top_z = seat_z + wall_h;                   // rim
in_w = W - 2 * wall_t;
in_l = L - 2 * end_t;
band_z = deck_z + deck_t / 2;             // band line between the tub and the frame
wp = wheel_d / 7;                          // size of the squares of a plates-style wheel
// half height of the plates-style wheel: the lowest row of squares whose centre fits in the circle
function wheel_rows(k) = (pow(k + 0.5, 2) + 0.25 <= pow(wheel_d / 2 / wp, 2)) ? wheel_rows(k + 1) : k;
wheel_half = style == "plates" ? wheel_rows(0) * wp : wheel_d / 2;
tab_w = style == "plates" ? 4 * wp : 6;    // width of the wall tab behind a wheel
assert(style == "planks" || style == "plates", "style must be planks or plates");
wheel_bottom_z = max(-track_h + table_gap, rail_gap - wheel_drop);  // fake wheel bottoms (z 0 = rail top)
wheel_zc = wheel_bottom_z + wheel_half;

NAMES = [
  ["POCKET", [0, 0, seat_z], "centre of the cube's seat, floor of the pocket"],
  ["CAVITY", [0, 0, deck_z - 1], "inside the hollow that swallows the chassis"],
  ["W1", [-wheel_x, -W / 2 - wheel_out, wheel_zc], "fake wheel, FRONT (-Y) side, toward LEFT (-X)"],
  ["W2", [wheel_x, -W / 2 - wheel_out, wheel_zc], "fake wheel, FRONT (-Y) side, toward RIGHT (+X)"],
  ["W3", [-wheel_x, W / 2 + wheel_out, wheel_zc], "fake wheel, BACK (+Y) side, toward LEFT (-X)"],
  ["W4", [wheel_x, W / 2 + wheel_out, wheel_zc], "fake wheel, BACK (+Y) side, toward RIGHT (+X)"]
];
echo(NAMES = NAMES);
assert(wall_h <= 10, "walls must be no taller than 10: lower wall_h");
assert(pocket_depth < deck_t - 1, "the pocket cuts through the deck: lower pocket_depth or raise deck_t");
assert(wheel_x + wheel_d / 2 < L / 2 - 1, "the fake wheels run off the ends: lower wheel_x or wheel_d");
assert(W / 2 - wall_t > roadbed_w / 2 + 1.5, "the wheel tabs would rub the roadbed: widen the tub or lower roadbed_w");
assert(wheel_zc + wheel_d / 2 < band_z, "the fake wheels reach the band line: lower wheel_d");

module box_c(s, z0) translate([-s.x / 2, -s.y / 2, z0]) cube(s);

// fake wheel: round, standing out wheel_out, with a rim, six spokes and a hub
// (plates style: squares inside the same circle, with a smaller hub and a cross of cut-in spokes)
module fake_wheel(side) { if (style == "plates") square_wheel(side); else round_wheel(side); }
module square_disc(d, p, h) {
  n = ceil(d / p / 2);
  for (i = [-n : n - 1]) for (j = [-n : n - 1])
    if (pow((i + 0.5) * p, 2) + pow((j + 0.5) * p, 2) <= pow(d / 2, 2)) translate([i * p, j * p, 0]) cube([p + eps, p + eps, h]);
}
module square_wheel(side) {
  translate([0, side * W / 2, wheel_zc]) rotate([side * -90, 0, 0]) {
    difference() {
      translate([0, 0, -eps]) square_disc(wheel_d, wp, wheel_out + eps);
      translate([-wheel_d / 2, -wp / 4, wheel_out - tex_d]) cube([wheel_d, wp / 2, 1]);
      translate([-wp / 4, -wheel_d / 2, wheel_out - tex_d]) cube([wp / 2, wheel_d, 1]);
    }
    translate([0, 0, wheel_out - eps]) square_disc(wp * 2.2, wp, wheel_out / 2 + eps);
  }
}

// Plates, cut into one face. Local frame: u along the face (0..len), z up, cuts go toward +n (into the part). The face is a grid
// of squares: a flush frame around it, a flush band across at band_z and, on the long sides, a flush post up the middle. What is
// left are plates cut tex_d deep, with flush rivet squares in their corners and some half-deep squares sprinkled over them.
function is_frame(i, j, nu, nv, bj, post) =
  i == 0 || i == nu - 1 || j == 0 || j == nv - 1 || j == bj || (post && (i == floor((nu - 1) / 2) || i == ceil((nu - 1) / 2)));
function square_depth(i, j, nu, nv, bj, seed, post) =
  is_frame(i, j, nu, nv, bj, post) ? 0 :
  // rivet: a square that touches the frame on two sides (a plate corner)
  ((is_frame(i - 1, j, nu, nv, bj, post) || is_frame(i + 1, j, nu, nv, bj, post)) &&
   (is_frame(i, j - 1, nu, nv, bj, post) || is_frame(i, j + 1, nu, nv, bj, post))) ? 0 :
  let(r = rands(0, 1, 1, seed + i * 131 + j * 17)[0]) r < 0.14 ? tex_d * 0.5 : tex_d;

module face_plates(len, seed, post = false) {
  z0 = rail_gap; z1 = top_z - flare_h;
  nu = max(5, round(len / plate_square)); nv = max(5, round((z1 - z0) / plate_square));
  pu = len / nu; pv = (z1 - z0) / nv;
  bj = round((band_z - z0) / pv);
  for (i = [0 : nu - 1]) for (j = [0 : nv - 1]) {
    d = square_depth(i, j, nu, nv, bj, seed, post);
    if (d > 0) translate([i * pu - eps, -1, z0 + j * pv - eps]) cube([pu + 2 * eps, 1 + d, pv + 2 * eps]);
  }
}

module round_wheel(side) {
  translate([0, side * W / 2, wheel_zc]) rotate([side * -90, 0, 0]) {
    difference() {
      translate([0, 0, -eps]) cylinder(d = wheel_d, h = wheel_out + eps);
      translate([0, 0, wheel_out - tex_d]) linear_extrude(1) difference() {
        circle(d = wheel_d - 1.8);
        for (a = [0, 60, 120]) rotate(a) square([wheel_d, 1], center = true);
      }
    }
    cylinder(d = 2.8, h = wheel_out * 1.5);
  }
}

// Planks and straps, cut into one face. Local frame: u along the face (0..len), z up, cuts go toward +n (into the part).
// Straight grooves between the planks stop at the upright straps; each strap carries a round rivet dimple on every other plank.
module face_planks(len, straps) {
  z0 = rail_gap; z1 = top_z - flare_h; dz = (z1 - z0) / planks;
  difference() {
    for (k = [1:planks-1]) translate([-1, -1, z0 + k * dz - plank_gap / 2]) cube([len + 2, 1 + tex_d, plank_gap]);
    for (u = straps) translate([u - strap_w / 2, -2, z0 - 1]) cube([strap_w, 4, z1 - z0 + 2]);
  }
  for (u = straps) for (k = [0:2:planks-1]) translate([u, -1, z0 + (k + 0.5) * dz]) rotate([-90, 0, 0]) cylinder(d = 1.3, h = 1 + tex_d, $fn = 24);
}

module texture() { if (style == "plates") plates_texture(); else planks_texture(); }
module plates_texture() {
  // FRONT (-Y) and BACK (+Y) sides
  translate([-L / 2, -W / 2, 0]) face_plates(L, 11, true);
  translate([L / 2, W / 2, 0]) rotate([0, 0, 180]) face_plates(L, 23, true);
  // LEFT (-X) and RIGHT (+X) ends
  translate([-L / 2, W / 2, 0]) rotate([0, 0, -90]) face_plates(W, 37);
  translate([L / 2, -W / 2, 0]) rotate([0, 0, 90]) face_plates(W, 41);
}
module planks_texture() {
  side = [strap_w / 2 + 0.6, L / 2, L - strap_w / 2 - 0.6]; ends = [strap_w / 2 + 0.6, W - strap_w / 2 - 0.6];
  // FRONT (-Y) and BACK (+Y) sides
  translate([-L / 2, -W / 2, 0]) face_planks(L, side);
  translate([L / 2, W / 2, 0]) rotate([0, 0, 180]) face_planks(L, side);
  // LEFT (-X) and RIGHT (+X) ends
  translate([-L / 2, W / 2, 0]) rotate([0, 0, -90]) face_planks(W, ends);
  translate([L / 2, -W / 2, 0]) rotate([0, 0, 90]) face_planks(W, ends);
}

// the flare: a lip round the rim standing out flare_out, its underside sloped at 45 degrees (no overhang either way up)
module flare() {
  hull() {
    box_c([L + 2 * flare_out, W + 2 * flare_out, flare_h - flare_out], top_z - flare_h + flare_out);
    box_c([L, W, flare_h], top_z - flare_h);
  }
}

// Chassis side surfaces measured on the scan (outermost 10 % at z 6.5..12.5), [x, +Y side y, -Y side y]
SCAN_SIDE = [[-15, 5.30, 5.46], [1.5, 5.31, 5.33], [15.5, 5.41, 5.37]];
notch_x0 = -5.40; notch_x1 = -3.30;      // notch along X on the scan (both sides)
notch_floor = 4.15;                      // notch floor, |y|, on the scan
notch_z0 = 12.4;                         // notch starts this high (it runs up to the chassis top)
// the notch tapers to a point at the bottom (scan, both sides): [z, x0, x1, floor |y|]
NOTCH_TAPER = [[14.2, -5.30, -3.20, 4.15], [12.0, -5.25, -3.75, 4.15], [10.5, -4.90, -4.10, 4.22], [9.6, -4.70, -4.35, 4.42]];
NOTCH_SIDE = [5.30, 5.38];               // chassis side under the notch, z 8 to 9.5, [+Y, -Y]
bulge_y = 5.59;                          // bulge on the chassis side at z 7.5 (the widest point), both sides
clip_x0 = -5.30; clip_x1 = -3.30;        // spring finger along X
relief_x0 = 6.75; relief_x1 = 11.75;     // the chassis's own clip slits on the scan, both sides
function side_y(x, s) = let(r = [for (t = SCAN_SIDE) if (abs(t[0] - x) < 0.01) t]) len(r) ? (s > 0 ? r[0][1] : r[0][2]) : 5.4;

module fit_ribs() {
  rib_z0 = max(rail_gap, swing_z);          // ribs stay out of the swivel room
  // press-fit ribs: tip pushes press into the chassis side, 1 mm lead-in chamfer at the bottom
  for (x = press_x) for (s = [-1, 1]) {
    tip = side_y(x, s) - press;
    hull() {
      translate([x - press_w / 2, s > 0 ? tip : -tip - 2, rib_z0 + 1]) cube([press_w, 2, deck_z - rib_z0 - 1 + eps]);
      translate([x - press_w / 2, s > 0 ? tip + 0.6 : -tip - 2.6 + 0.6 - 0.6, rib_z0]) cube([press_w, 2, eps]);
    }
  }
  if (notch_clip) for (s = [-1, 1]) translate([0, 0, scan_dz]) notch_clip_part(s);
}

// profile of the spring finger across Y (u = distance out from the centre line) against z, inner side first
function clip_profile(sd) = let(
    relief = bulge_y + 0.06,             // hollow the bulge sits in
    tip = bulge_y - clip_catch,          // barb tip
    out = relief + clip_finger_t)
  [[sd, scan_roof + eps], [sd, 8.2], [relief, 7.9], [relief, 7.1], [tip, 6.55], [tip, 6.45], [relief, 6.0],
   [out, 6.0], [out, scan_roof + eps]];

// one snap clip on side s: spring finger hanging from the deck, tapered key into the notch, barb under the bulge
module notch_clip_part(s) {
  sd = s > 0 ? NOTCH_SIDE[0] : NOTCH_SIDE[1];
  mirror([0, s > 0 ? 0 : 1, 0]) {
    // finger
    translate([clip_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(clip_x1 - clip_x0) polygon(clip_profile(sd));
    // key: hull of the notch's cross-sections, pressing clip_press into the floor, joined to the finger face
    hull() for (t = NOTCH_TAPER) {
      ztop = t[0] == NOTCH_TAPER[0][0] ? scan_roof : t[0];
      translate([t[1], t[3] - clip_press, ztop]) cube([t[2] - t[1], sd - t[3] + clip_press + eps, eps]);
    }
  }
}

// room round the spring finger so it can flex (cut before the finger is added)
module notch_clip_slot(s) {
  sd = s > 0 ? NOTCH_SIDE[0] : NOTCH_SIDE[1];
  out = bulge_y + 0.06 + clip_finger_t + clip_gap;
  mirror([0, s > 0 ? 0 : 1, 0])
    translate([clip_x0 - clip_gap, sd - 0.5, rail_gap - 1]) cube([clip_x1 - clip_x0 + 2 * clip_gap, out - sd + 0.5, deck_z - rail_gap + 1]);
}

module tub(hollow = false) {
  union() {
    difference() {
      union() { box_c([L, W, top_z - rail_gap], rail_gap); flare(); }
      // the cavity: everything under the deck inside the skirt walls (shell only)
      if (hollow) box_c([in_l, in_w, deck_z - rail_gap + eps], rail_gap - eps);
      // the chassis STL (solid only)
      if (!hollow && chassis_stl != "") translate(chassis_stl_offset + [0, 0, scan_dz]) import(chassis_stl);
      // room for the chassis wheels to swivel: the cut-out, swing_wide wider, below swing_z
      if (!hollow && chassis_stl != "" && swing_wide > 0 && swing_z > rail_gap) intersection() {
        for (t = [-1, 0, 1]) translate(chassis_stl_offset + [0, t * swing_wide / 2, scan_dz]) import(chassis_stl);
        translate([-60, -60, rail_gap - 1]) cube([120, 120, swing_z - rail_gap + 1]);
      }
      // room for the notch clips' spring fingers
      if (!hollow && notch_clip) for (s = [-1, 1]) notch_clip_slot(s);
      // room for the clip to flex
      if (!hollow && clip_relief > 0) for (s = [-1, 1])
        translate([relief_x0, s > 0 ? 5.4 : -5.4 - 0.3 - clip_relief - 0.5, rail_gap - 1]) cube([relief_x1 - relief_x0, 0.8 + clip_relief, deck_z - rail_gap + 1 - eps]);
      // the tub
      box_c([in_l, in_w, top_z - tub_z + 1], tub_z);
      // the pocket for the cube
      box_c([pocket_w, pocket_w, pocket_depth + eps], seat_z);
      texture();
    }
    // locating ribs from the side walls to the chassis sides
    if (!hollow && chassis_stl != "") fit_ribs();
    if (hollow && rib_on) for (x = rib_x) for (sy = [-1, 1])
      translate([x - rib_t / 2, sy > 0 ? cav_w / 2 : -in_w / 2 - eps, deck_z - rib_h])
        cube([rib_t, (in_w - cav_w) / 2 + eps, rib_h + eps]);
    if (wheels) for (x = [-wheel_x, wheel_x]) for (sy = [-1, 1]) {
      translate([x, 0, 0]) fake_wheel(sy);
      // tab of side wall behind the wheel, down to the wheel bottom, so a push on the wheel goes into the shell
      if (wheel_bottom_z < rail_gap)
        translate([x - tab_w / 2, sy > 0 ? W / 2 - wall_t : -W / 2 - eps, wheel_bottom_z])
          cube([tab_w, wall_t + eps, rail_gap - wheel_bottom_z + eps]);
    }
  }
}

if (part == "solid") tub(false);
if (part == "print") translate([0, 0, top_z]) rotate([180, 0, 0]) tub(false);
if (part == "fit") difference() { tub(false); translate([-50, -50, -20]) cube([100, 50, 80]); }
if ($preview && show_chassis && (part == "solid" || part == "fit")) translate([0, 0, scan_dz]) %import("chassis_scan_view.stl");
if (part == "shell") tub(true);
if (part == "scene") {
  color(scene_color) render() tub(false);
  %box_c([chassis_l, chassis_w, chassis_h - 0.01], 0.01);
  color("#ffd21f", 0.9) box_c([cube_size, cube_size, cube_size], seat_z);
  color("#555") for (sy = [-1, 1]) translate([-45, sy * 3.25 - 0.4, -1.5]) cube([90, 0.8, 1.5]);
}

module name_tags() if (show_names && $preview) for (n = NAMES) translate(n[1]) {
  color("red") sphere(d = $vpd / 150, $fn = 12);
  color("black") rotate($vpr) translate([$vpd / 120, $vpd / 120, $vpd / 60])
    linear_extrude(0.01) text(n[0], size = $vpd / 60, font = "Liberation Sans:style=Bold");
}
name_tags();
