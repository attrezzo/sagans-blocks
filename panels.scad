// Sagan's Blocks: PANELS: a hinged door, a window, a fence and a fence corner for the 20 mm cubes.
//
// No base plates. Every part is a flat panel, one block wide, with magnets in each corner of its frame or posts, on
// the same spots as the corner magnets of the blocks. So a panel snaps onto the block below it, a block snaps onto
// its top edge, and panels and blocks snap on at its sides. The pattern repeats every 20 mm.
// Fence and fence corner: one loose magnet per chamber. It turns by itself, so fence sections always join.
// Door and window: two fixed magnets per pocket, which keeps their frames slim. They point through the panel and
// change direction from corner to corner. Side by side or stacked, two of them attract, turned around or upside down
// too. At a right angle, or with a window lying on its side, they push apart: put a block in the corner.
// A panel stands along the edge of its block, flush with the block's face, like the wall of a house. It can be
// turned around to sit on the opposite edge.
//
// Printing: everything lies flat on its face, no supports. That also makes the parts strong along their length.
// The door prints in one go, already on its hinge: let it cool, then work the leaf loose gently.
// FENCE MAGNETS: drop one magnet into each chamber, any way round.
// DOOR AND WINDOW MAGNETS (3 x 2 mm discs): stack them all into one rod and put a dot on the same end of every magnet.
// In a pocket with a + on its floor the dots face you, in a pocket without a + they face away. Two magnets go in each
// pocket; a drop of super glue holds them, they don't have to turn. Use the same rod for all doors and windows. Before you glue, hold it against a finished one: it has to snap on.
// Then glue a cap over each pocket (part = cap) with super glue on all four edges and on the ledge it lies on: the
// glue keeps the magnets in.
// The fence corner is two pieces: glue the peg of corner_short into the slot in corner_long.
// Recommended: 4 wall loops, 40 % gyroid infill or more, so the parts take a footstep better.
//
// A part only holds where the neighbor has corner magnets of its own.
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
include <settings.scad>
include <patterns.scad>

/* [Building part] */
// Which part to make
piece = "swing_door"; // [swing_door, diamond_window, cross_fence, cross_corner]
// "all" = standing, as used. "print" = flat, as printed (door, window, fence). "corner_long" and "corner_short" are the two halves of the fence corner. "cap" closes one magnet pocket: one size for door and window, a bigger one for the fence. "back" shows the pockets.
part = "all"; // [all, back, print, frame, pane, corner_long, corner_short, cap]
// Turn the door leaf in the picture (degrees)
door_open = -60; // [-90:5:90]
// Gap around the hinge and between the hinge cones (mm). Raise it if the door prints stuck, lower it if it wobbles.
hinge_gap = 0.35; // [0.2:0.05:0.6]
// Gap around the rest of the door leaf (mm)
leaf_gap = 0.5; // [0.3:0.05:0.8]
// Fill the window with a thin pane, printed in clear filament. Costs a few mixed layers. Off = open holes between the bars.
window_pane = false;
// Thickness of the pane (mm)
pane_t = 1.0; // [0.6:0.2:2]
// Depth of the carved lines (mm)
line_depth = 0.4; // [0.2:0.2:0.8]

/* [Hidden] */
$fn = 48; e = 0.01;
panel_color = color_honey; pane_color = color_mint;
W = cube_size;
ew = 0.6;                                   // wall between a magnet and the neighbor
hole = magnet_diameter + 0.3;               // pocket: a snug round hole, two magnets deep
stack = 2*magnet_thickness + 0.2;
face_t = 1.0;                               // material in front of the magnets
cap_t = 1.2; cap_gap = 0.1; rest = 1.2; cap_rest = 1.2;     // the cap lies on a ledge on one side of the hole and on its corners
T = face_t + stack + cap_t;                 // thickness of every panel
C = ew + hole + rest + 0.6;                 // solid corner of the window
bar_w = ew + hole + 0.7;                    // door rails: as slim as the fixed magnets allow
jamb = 2.2;                                 // window sides between the corners
px = W/16;                                  // one square of the block patterns

// ---- shared: everything is drawn lying on its face. x = across, y = up, z = thickness ----
module box(x0, x1, y0, y1, z0 = 0, z1 = T) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
// Pocket in a corner; sx, sy = which way is out
module pocket(x, y, sx, sy) translate([x, y, 0]) scale([-sx, -sy, 1]) {
  c = ew + hole/2;
  translate([c, c, face_t]) cylinder(d = hole, h = T);
  box(ew, ew + hole + rest, ew, ew + hole, T - cap_t, T + 1);
  if (sx*sy > 0) for (a = [0, 90]) translate([c, c, face_t]) rotate(a) cube([2, 0.6, 0.8], center = true);   // the + : dots face you
}
module pockets(H) for (sx = [-1, 1], y = [0, H]) pocket(sx*W/2, y, sx, y == 0 ? -1 : 1);
// Chamber for a loose magnet in a fence post, with a ledge for the cap toward the middle of the post
module chamber(x, y, sx, sy) translate([x, y, 0]) scale([-sx, -sy, 1]) {
  difference() {
    box(ew, ew + magnet_pocket, ew, ew + magnet_pocket, T - cap_t - magnet_pocket, T - cap_t + e);
    // two rests under the far corners of the cap, 45 degrees below, so the cap lies on three sides and cannot tip in
    for (m = [0, 1]) translate([ew + m*magnet_pocket, ew, T - cap_t]) mirror([m, 0, 0])
      hull() { translate([0, 0, -cap_rest]) cube(e); linear_extrude(e/2) polygon([[0, 0], [cap_rest, 0], [0, cap_rest]]); }
  }
  box(ew, ew + magnet_pocket, ew, ew + magnet_pocket + rest, T - cap_t, T + 1);
}
module chambers(H, sides = [-1, 1]) for (sx = sides, y = [0, H]) chamber(sx*W/2, y, sx, y == 0 ? -1 : 1);
module cap() { a = (piece == "cross_fence" || piece == "cross_corner" ? magnet_pocket : hole) - 2*cap_gap; cube([a + rest, a, cap_t]); }
// Carved lines, the same on front and back
module line(x0, x1, y0, y1, t = T) for (z = [-1, t - line_depth]) box(x0, x1, y0, y1, z, z + 1 + line_depth);

// ---- door: frame and leaf in one print ----
// The leaf turns on two cones that stand on the top and bottom rail and reach into its rounded edge. So there are no
// hinge knuckles in the opening and the leaf fills it. The rails are as low as the 3 mm magnets in their ends allow.
door_h = 2*W;
post_w = 2.4;                               // the two upright sides of the frame
rail_h = bar_w;                             // top and bottom rail
leaf_t = T - 0.8; hz = leaf_t/2;            // thickness of the leaf; hinge axis in the middle of it
hr = hz + 0.4;                              // radius of the leaf's rounded edge
hx = -W/2 + post_w + hinge_gap + hr;        // hinge axis
ly0 = rail_h + hinge_gap; ly1 = door_h - rail_h - hinge_gap; lx1 = W/2 - post_w - leaf_gap;
cone_h = 1.8; cone_r = 2.0; cone_tip = 0.4;
foot = 0.25;                                // more room around the leaf in the first layers, which spread on the bed
module cone(y, d, g = 0) translate([hx, y, hz]) rotate([d > 0 ? -90 : 90, 0, 0]) translate([0, 0, -e]) cylinder(r1 = cone_r + g, r2 = cone_tip + g, h = cone_h + g);
module door_frame() {
  difference() {
    box(-W/2, W/2, 0, door_h);
    box(-W/2 + post_w, W/2 - post_w, rail_h, door_h - rail_h, -1, T + 1);
    pockets(door_h);
  }
  cone(rail_h, 1); cone(door_h - rail_h, -1);
}
module door_leaf() difference() {
  union() {
    box(hx, lx1, ly0, ly1, 0, leaf_t);
    intersection() { translate([hx, ly0, hz]) rotate([-90, 0, 0]) cylinder(r = hr, h = ly1 - ly0); box(-W, W, 0, door_h, 0, leaf_t); }
  }
  cone(rail_h, 1, hinge_gap); cone(door_h - rail_h, -1, hinge_gap);
  for (y = [ly0, ly1]) box(-W, W, y - foot, y + foot, -1, 0.4);
  // a carved rim, a diagonal brace, a six-sided window and a finger pull
  lx0 = hx - 1.8; mx = (lx0 + lx1)/2; wy = ly1 - 6.5;
  for (z = [-1, leaf_t - line_depth]) translate([0, 0, z]) linear_extrude(1 + line_depth) difference() {
    translate([lx0 + 1, ly0 + 1]) square([lx1 - lx0 - 2, ly1 - ly0 - 2]);
    translate([lx0 + 1.8, ly0 + 1.8]) square([lx1 - lx0 - 3.6, ly1 - ly0 - 3.6]);
  }
  for (z = [-1, leaf_t - line_depth]) translate([0, 0, z]) linear_extrude(1 + line_depth) for (d = [0, 2.4])
    hull() { translate([lx0 + 2.2, ly0 + 2.4 + d]) circle(d = 0.8); translate([lx1 - 2.2, wy - 6.6 + d]) circle(d = 0.8); }
  translate([mx, wy, -1]) rotate(30) cylinder(r = min(3.2, (lx1 - lx0)/2 - 2.4), h = T + 2, $fn = 6);
  for (z = [-1, leaf_t - 1.2]) box(lx1 - 2, lx1 + 1, door_h/2 - 2.5, door_h/2 + 1.5, z, z + 2.2);
}
module door(a = 0) { door_frame(); translate([hx, 0, hz]) rotate([0, -a, 0]) translate([-hx, 0, -hz]) door_leaf(); }

// ---- window: a diamond-shaped opening between four solid corners ----
dia_r = min(W/2 - jamb, 2*(W/2 - C) - 0.1);      // center to point; keeps clear of the magnet corners
module opening(g = 0) translate([0, W/2, -1]) linear_extrude(T + 2) rotate(45) square((dia_r + g)*sqrt(2), center = true);
bar = 2;                                    // the upright bar of the window
module bars() intersection() { box(-bar/2, bar/2, 0, W, 0, T - 1.2); opening(e); }
module window_frame() {
  difference() {
    box(-W/2, W/2, 0, W);
    opening(); if (window_pane) intersection() { opening(0.6); box(-W, W, -1, W + 1, -1, pane_t); }
    pockets(W);
  }
  if (window_pane) bars_in_pane(); else bars();
}
module bars_in_pane() { bars(); intersection() { box(-bar/2, bar/2, 0, W, 0, pane_t); opening(0.6 + e); } }
module window_pane() difference() {
  intersection() { opening(0.6); box(-W, W, -1, W + 1, 0, pane_t); }
  box(-bar/2, bar/2, -1, W + 1, -1, T);
}

// ---- fence: a post at each end, crossed bars between them ----
post_x = ew + magnet_pocket + 0.8;          // fence posts: as slim as the loose magnets allow
post_y = ew + magnet_pocket + rest + 0.6;   // the line on a post keeps clear of the chambers
assert(T - cap_t - magnet_pocket >= 0.6, "the magnet needs a deeper fence: raise face_t");
rail_t = T - 1.2;
cross_w = 3.4;
module rails(x0, x1) intersection() { box(x0, x1, 0, W, 0, rail_t);
  linear_extrude(rail_t) for (s = [-1, 1]) hull() { translate([x0, s < 0 ? cross_w/2 : W - cross_w/2]) circle(d = cross_w); translate([x1, s < 0 ? W - cross_w/2 : cross_w/2]) circle(d = cross_w); } }
module post(s, w = post_x) difference() { box(min(s*W/2, s*(W/2 - w)), max(s*W/2, s*(W/2 - w)), 0, W); line(s*(W/2 - w/2) - 0.4, s*(W/2 - w/2) + 0.4, post_y, W - post_y); }
module fence(left = post_x) difference() { union() { rails(-W/2 + post_x - 1, W/2 - post_x + 1); post(-1, left); post(1); } chambers(W); }
// Corner: a full fence with a slot in its back, and a shorter one with a peg
peg_l = 1.4; peg_w = 4; peg_g = 0.15;
module corner_long() difference() { fence(T); box(-W/2 + 1.2 - peg_g, -W/2 + T - 1.2 + peg_g, W/2 - peg_w/2 - peg_g, W/2 + peg_w/2 + peg_g, T - peg_l - 0.2, T + 1); }
module corner_short() {
  xs = -W/2 + T;                             // starts at the back of the long panel
  difference() { union() { rails(xs, W/2 - post_x + 1); post(1); box(xs, xs + 2.4, 0, W); } chambers(W, [1]); }
  // peg, sloped below so it prints without support
  translate([0, W/2 + peg_w/2, 0]) rotate([90, 0, 0]) linear_extrude(peg_w) polygon([[xs + e, 1.2], [xs - peg_l, 1.2 + peg_l], [xs - peg_l, T - 1.2], [xs + e, T - 1.2]]);
}

// ---- pictures and exports ----
module stand() translate([0, -W/2, 0]) rotate([90, 0, 180]) children();   // face to the front (-Y), flush with the block
module flat() { if (piece == "swing_door") color(panel_color) render(convexity = 10) door(part == "print" ? 0 : door_open);
  else if (piece == "diamond_window") { color(panel_color) render(convexity = 10) window_frame(); if (window_pane) color(pane_color) render() window_pane(); }
  else if (piece == "cross_fence") color(panel_color) render(convexity = 10) fence();
  else color(panel_color) render(convexity = 10) corner_long(); }
module standing() {
  stand() flat();
  // the short half runs back along the right edge, its face outward
  if (piece == "cross_corner") color(panel_color) multmatrix([[0, 0, -1, W/2], [1, 0, 0, 0], [0, -1, 0, W], [0, 0, 0, 1]]) render(convexity = 10) corner_short();
}
if (part == "all") standing();
else if (part == "back") rotate(180) standing();
else if (part == "print") flat();
else if (part == "frame") { if (piece == "diamond_window") window_frame(); else if (piece == "swing_door") door_frame(); }
else if (part == "pane") { if (piece == "diamond_window" && window_pane) window_pane(); }
else if (part == "corner_long") { if (piece == "cross_corner") corner_long(); }
else if (part == "corner_short") { if (piece == "cross_corner") corner_short(); }
else if (part == "cap") cap();
