// Sagan's Blocks: Animals: pig, sheep, cat and cow. Each is two 20 mm blocks long, with the face, legs, wool and tail carved in as real 3D relief.
// Every block is solid (print it with infill) and closed by a lid on the side where the two blocks meet, so the seam is hidden.
// The body prints with the lid side on the bed and the face or the rump pointing up. The relief only goes INTO the block, and it is
// left out near the magnets and at the joint. The cow has a small head on its front block and cutouts for its four legs; the legs are in horse.scad.
// ASSEMBLY: drop one magnet into each of the four pockets of the lid, put the key in, and glue the lid to the body with super glue all
// around. The cow also gets a glued cover over the magnet above each leg. The glue is all that keeps the magnets in, so don't leave it out.
// Magnets are only where body parts meet: four at the joint, and one above each leg of the cow, all in the corner spots of the base block.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
include <animal-settings.scad>
include <animal-patterns.scad>
include <base-cube.scad>

/* [Animal] */
// Which block to make
block = "pig_front"; // [pig_front, pig_rear, sheep_front, sheep_rear, cat_front, cat_rear, cow_front, cow_rear]
// What to render. body_color_N = one filament's part of the body (load them together as one object); lid = the lid at the joint; magnet_cover = closes the magnet above a cow leg, two per cow block; key = lines up body and lid, one per block.
part = "assembled"; // [assembled, body_color_1, body_color_2, body_color_3, body_color_4, lid, magnet_cover, key]

/* [Hidden] */
block_check = false;
cube_standalone = false;
two_lids = false;
assert(magnet_pocket < 4.5, "The animals are drawn for 3 x 2 mm magnets: bigger ones leave the walls too thin");
sa = [for (b = animal_blocks) if (b[0] == block) b][0];
assert(sa != undef, str("Unknown animal block: ", block));
sq_ = S/16;
zs = mag_ze;                    // plate | body: the plate is exactly as thick as its magnet pockets are deep
cover_t = mag_zb;               // magnet cover = the wall under the magnet
legs_cut = sa[7] > 0;           // cow: cutouts for the legs
inlay = 0.4;                    // depth of inlaid colors (mm), whole layers
// Frame: X across, Y up (0 = ground), Z from the joint (0) to the face or rump (S). This is also how both pieces print.

// ---- outline of row r (0 = top) in X/Z: the two sides follow the side map, overhangs become 45 degree slopes
function dep(r, c) = sa[3][r][c]*relief_step;
function side_pts(r) = concat([[0, dep(r, 15)]],
  [for (c = [14:-1:0]) let(z = S - (c+1)*sq_, a = dep(r, c+1), b = dep(r, c)) each [[a > b ? z - (a-b) : z, a], [z, b]]],
  [[S, dep(r, 0)]]);
module row2d(r) {
  p = side_pts(r);
  difference() {
    union() {
      polygon(concat([for (q = p) [S/2 - q[1], q[0]]], [for (i = [len(p)-1:-1:0]) [-S/2 + p[i][1], p[i][0]]]));
      for (c = [0:15]) if (sa[2][r][c] > 0) translate([-S/2 + max(c*sq_, dep(r, 0)) - eps, S - 0.5]) square([min((c+1)*sq_, S - dep(r, 0)) - max(c*sq_, dep(r, 0)) + 2*eps, 0.5 + sa[2][r][c]*relief_step]);
    }
    for (c = [0:15]) if (sa[2][r][c] < 0) translate([-S/2 + c*sq_ - eps, S + sa[2][r][c]*relief_step]) square([sq_ + 2*eps, S]);
  }
}
module rows() for (r = [0:15]) translate([0, S - r*sq_ + (r == 0 ? 0 : eps), 0]) rotate([90, 0, 0]) linear_extrude(sq_ + (r == 0 ? 0 : eps)) row2d(r);
// ---- back relief, one strip per column
function bdep(r, c) = sa[4][r][c]*relief_step;
module back_cut() for (c = [0:15]) if (max([for (r = [0:15]) sa[4][r][c]]) > 0) translate([-S/2 + c*sq_ - eps, 0, 0]) rotate([90, 0, 90]) linear_extrude(sq_ + 2*eps)
  polygon(concat([[S + 1, -1], [S - bdep(15, c), -1]],
    [for (r = [14:-1:0]) let(z = S - (r+1)*sq_, a = bdep(r+1, c), b = bdep(r, c)) each [[S - a, a > b ? z - (a-b) : z], [S - b, z]]],
    [[S - bdep(0, c), S], [S + 0.001 + 1, S]]));
// ---- cow head: every part of it starts at the front of the block, so it prints standing up without support
module hb(x0, x1, y0, y1, l0, l1) translate([x0*sq_, S - y1*sq_, S + l0*sq_]) cube([(x1-x0)*sq_, (y1-y0)*sq_, (l1-l0)*sq_]);   // squares: across, down from the back, forward
cow_step = 6;                                                     // where the muzzle starts to stand out
cow_eye = cow_step - 0.88;                                        // floor of the eyes, on a whole 0.2 mm layer
module cow_head() difference() {
  union() { hb(-5, 5, 1, 12, -0.4, cow_step); hb(-5, 5, 7, 12, 0, cow_step + 2.4); for (s = [-7, 5 - eps]) hb(s, s + 2 + eps, 2, 4, -0.4, 3); }
  for (x = [-4, 2]) hb(x, x + 2, 3, 5, cow_eye, 9);               // eyes
  for (x = [-3, 2]) hb(x, x + 1, 8, 9, cow_step + 1.6, 10);       // nostrils
  hb(-2, 2, 10.4, 11, cow_step + 2.1, 10);                        // mouth
}
// Cover above a leg: as wide as the ceiling of the cutout, so it has a lot of glue area. One corner is cut off at 45 degrees, so the seat prints without support.
seat_x = S/2 - leg_w - recess_fit; seat_w = mag_xo - seat_x; seat_h = leg_w + recess_fit - mag_zb;
module cover_outline(w, h) { c = max(0, mag_xi - 1 - seat_x); polygon([[0, 0], [w, 0], [w, h], [c, h], [0, h - c]]); }
module magnets_cut() for (s = [0, 1]) mirror([s, 0, 0]) {
  translate([mag_xi, mag_zb, mag_zb]) cube([magnet_pocket, magnet_pocket, magnet_pocket + eps]);                       // joint, bottom corner
  translate([mag_xi, S/2 + mag_xi, mag_zb]) cube([magnet_pocket, magnet_pocket, magnet_pocket + eps]);                // joint, top corner
  if (legs_cut) {
    translate([mag_xi, leg_recess - 1, S - mag_zb - magnet_pocket]) cube([magnet_pocket, 1 + mag_zb + magnet_pocket, magnet_pocket]);     // above the leg, open below
    translate([seat_x, leg_recess + cover_t, S - leg_w - recess_fit]) rotate([90, 0, 0]) linear_extrude(1 + cover_t) cover_outline(seat_w, seat_h);    // seat for its cover
    translate([S/2 - leg_w - recess_fit, -1, S - leg_w - recess_fit]) cube([S, 1 + leg_recess, S]);                  // cutout for the leg
  }
}
key_w = 5; key_d = 2;
module whole() difference() {
  union() { difference() { rows(); back_cut(); } if (sa[7] == 2) cow_head(); }
  magnets_cut();
  translate([-key_w/2, S/2 - key_w/2 + 1, zs - key_d]) cube([key_w, key_w, 2*key_d]);
}
module zcut(a, b) intersection() { whole(); translate([-S, -1, a]) cube([2*S, 2*S, b - a]); }
// ---- colors on the end: k = 1, 2, 3
module inlaid(k) for (r = [0:15]) for (c = [0:15]) if (sa[5][r][c] == k) let(g = 0.02 - 0.005*k)
  let(top = S + sa[2][r][c]*relief_step, low = zs + 0.2*floor((top - inlay - zs)/0.2 + 0.01) + 0.002)      // the hidden lower face is on a whole 0.2 mm layer
  translate([-S/2 + c*sq_ - g, S - (r+1)*sq_ - g, low]) cube([sq_ + 2*g, sq_ + 2*g, top + 0.01 - low]);
module cow_eyes() for (x = [-4, 2]) hb(x - 0.01, x + 2.01, 2.99, 5.01, cow_eye - inlay/sq_, cow_eye + 0.01);      // black floor of the eyes
module color_zone(k) {
  if (sa[7] == 2 && k == 2) cow_eyes();
  if (sa[6][0] == k && k > 0) translate([-S, -1, S + sa[6][1]*relief_step + 0.002]) cube([2*S, S + 1.5, S]);
  inlaid(k);
}
nk = len(sa[1]);
module body(k) {
  if (k == 0) difference() { zcut(zs, 2*S); for (j = [1:1:nk-1]) color_zone(j); }
  else difference() { intersection() { zcut(zs, 2*S); color_zone(k); } for (j = [k+1:1:nk-1]) { inlaid(j); if (sa[7] == 2 && j == 2) cow_eyes(); } }
}
module joint_plate() zcut(-1, zs);
module magnet_cover() linear_extrude(cover_t) offset(delta = -0.1) cover_outline(seat_w, seat_h);
module key() translate([-key_w/2 + 0.1, -key_w/2 + 0.1, 0]) cube([key_w - 0.2, key_w - 0.2, 2*key_d - 0.3]);

if (part == "assembled") { for (k = [0:nk-1]) color(sa[1][k][1]) render() body(k); color(sa[1][0][1]) render() joint_plate(); }
for (k = [0:nk-1]) if (part == str("body_color_", k+1)) translate([0, 0, -zs]) body(k);
if (part == "lid") joint_plate();
if (part == "magnet_cover") magnet_cover();
if (part == "key") key();
