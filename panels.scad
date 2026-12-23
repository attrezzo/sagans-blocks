// Sagan's Blocks: PANELS: a hinged door, a window, a fence and a fence corner for the 20 mm cubes.
//
// No base plates. Every part is a flat panel, one block wide, with a loose magnet in each corner of its frame or
// posts, on the same spots as the corner magnets of the blocks. So a panel snaps onto the block below it, a block
// snaps onto its top edge, and panels and blocks snap on at its sides. The pattern repeats every 20 mm.
// A panel stands along the edge of its block, flush with the block's face, like the wall of a house. It can be
// turned around to sit on the opposite edge.
//
// Printing: everything lies flat on its face, no supports. That also makes the parts strong along their length.
// The door prints in one go, already on its hinge: let it cool, then work the leaf loose gently.
// Drop one magnet into each chamber at the back and glue a cap over it (part = cap, one per magnet). Use super glue on all four edges of
// the cap and on the ledge it lies on: the glue is all that keeps the magnet in.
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
// "all" = standing, as used. "print" = flat, as printed (door, window, fence). "corner_long" and "corner_short" are the two halves of the fence corner. "cap" closes one magnet chamber. "back" shows the chambers.
part = "all"; // [all, back, print, frame, pane, corner_long, corner_short, cap]
// Turn the door leaf in the picture (degrees)
door_open = -60; // [-90:5:90]
// Gap around the hinge and between the hinge cones (mm). Raise it if the door prints stuck, lower it if it wobbles.
hinge_gap = 0.35; // [0.2:0.05:0.6]
// Gap around the rest of the door leaf (mm)
leaf_gap = 0.5; // [0.3:0.05:0.8]
// Thin pane in the window, printed in clear filament. Costs a few mixed layers. Off = open window.
window_pane = true;
// Thickness of the pane (mm)
pane_t = 1.0; // [0.6:0.2:2]
// Depth of the carved lines (mm)
line_depth = 0.4; // [0.2:0.2:0.8]

/* [Hidden] */
$fn = 48; e = 0.01;
panel_color = color_honey; pane_color = color_mint;
W = cube_size;
ew = 0.8;                                   // wall between a magnet and the neighbor (two lines of a 0.4 nozzle)
cap_t = 1.2; cap_gap = 0.1; rest = 0.7;     // the cap lies on a small ledge on the two inner sides of its chamber
T = ew + magnet_pocket + cap_t;             // thickness of every panel
C = ew + magnet_pocket + rest + 0.8;        // size of the solid corner around a magnet
jamb = 2.2;                                 // door and window sides between the corners
px = W/16;                                  // one square of the block patterns

// ---- shared: everything is drawn lying on its face. x = across, y = up, z = thickness ----
module box(x0, x1, y0, y1, z0 = 0, z1 = T) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
// Chamber in a corner; sx, sy = which way is out
module chamber(x, y, sx, sy) translate([x, y, 0]) scale([-sx, -sy, 1]) {
  box(ew, ew + magnet_pocket, ew, ew + magnet_pocket, ew, T + 1);
  box(ew, ew + magnet_pocket + rest, ew, ew + magnet_pocket + rest, T - cap_t, T + 1);
}
module chambers(H) for (sx = [-1, 1], y = [0, H]) chamber(sx*W/2, y, sx, y == 0 ? -1 : 1);
module cap() { a = magnet_pocket + rest - 2*cap_gap; cube([a, a, cap_t]); }
// Carved lines, the same on front and back
module line(x0, x1, y0, y1, t = T) for (z = [-1, t - line_depth]) box(x0, x1, y0, y1, z, z + 1 + line_depth);

// ---- door: frame and leaf in one print ----
door_h = 2*W;
hr = T/2;                                   // hinge radius
hz = T/2 - 0.4;                             // hinge axis; the barrel has a small flat on the bed
hx = -W/2 + jamb + hinge_gap + hr;          // hinge axis
leaf_t = 2*hz;
k0 = C + 5; k1 = door_h - C - 5;            // the frame's two hinge knuckles fill the space from the frame to here
module barrel(y0, y1, r = hr) intersection() {
  translate([hx, y0, hz]) rotate([-90, 0, 0]) cylinder(r = r, h = y1 - y0);
  box(-W, W, y0 - 1, y1 + 1, 0, T);
}
cone_h = 2.2; cone_r = 2.2;
foot = 0.25;
module cone(y, d, g = 0) translate([hx, y, hz]) rotate([d > 0 ? -90 : 90, 0, 0]) translate([0, 0, -e]) cylinder(r1 = cone_r + g, r2 = 0.5 + g, h = cone_h + g);
module door_frame() difference() {
  union() {
    difference() { box(-W/2, W/2, 0, door_h); box(-W/2 + jamb, W/2 - jamb, C, door_h - C, -1, T + 1); }
    for (k = [[C - e, k0], [k1, door_h - C + e]]) { barrel(k[0], k[1]); box(-W/2 + 1, hx, k[0], k[1], 0, hz + 1.5); }
  }
  cone(k0, -1, hinge_gap); cone(k1, 1, hinge_gap);
  chambers(door_h);
  for (y = [C/2, door_h - C/2]) line(-2.4, 2.4, y - 0.6, y + 0.6);
}
lx1 = W/2 - jamb - leaf_gap; ly0 = C + leaf_gap; ly1 = door_h - C - leaf_gap; lx0 = hx + hr + hinge_gap;
module door_leaf() difference() {
  union() {
    box(lx0, lx1, ly0, ly1, 0, leaf_t);
    box(hx, lx0 + e, k0 + hinge_gap, k1 - hinge_gap, 0, leaf_t);
    barrel(k0 + hinge_gap, k1 - hinge_gap);
    cone(k0 + hinge_gap, -1); cone(k1 - hinge_gap, 1);
  }
  // a little more room beside the knuckles in the first layers, which spread on the bed
  for (y = [k0 + hinge_gap, k1 - hinge_gap]) box(hx - hr - 1, lx0, y - foot, y + foot, -1, 0.4);
  // a carved rim, a diagonal brace, a six-sided window and a finger pull
  mx = (lx0 + lx1)/2; wy = ly1 - 6.5;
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
    chambers(W);
  }
  if (window_pane) bars_in_pane(); else bars();
}
module bars_in_pane() { bars(); intersection() { box(-bar/2, bar/2, 0, W, 0, pane_t); opening(0.6 + e); } }
module window_pane() difference() {
  intersection() { opening(0.6); box(-W, W, -1, W + 1, 0, pane_t); }
  box(-bar/2, bar/2, -1, W + 1, -1, T);
}

// ---- fence: a post at each end, crossed bars between them ----
rail_t = T - 1.2;
bar_w = 3.4;
module rails(x0, x1) intersection() { box(x0, x1, 0, W, 0, rail_t);
  linear_extrude(rail_t) for (s = [-1, 1]) hull() { translate([x0, s < 0 ? bar_w/2 : W - bar_w/2]) circle(d = bar_w); translate([x1, s < 0 ? W - bar_w/2 : bar_w/2]) circle(d = bar_w); } }
module post(s) difference() { box(min(s*W/2, s*(W/2 - C)), max(s*W/2, s*(W/2 - C)), 0, W); line(s*(W/2 - C/2) - 0.4, s*(W/2 - C/2) + 0.4, C, W - C); }
module fence() difference() { union() { rails(-W/2 + C - 1, W/2 - C + 1); post(-1); post(1); } chambers(W); }
// Corner: a full fence with a slot in its back, and a shorter one with a peg
peg_l = 1.4; peg_w = 4; peg_g = 0.15;
module corner_long() difference() { fence(); box(-W/2 + 1.2 - peg_g, -W/2 + T - 1.2 + peg_g, W/2 - peg_w/2 - peg_g, W/2 + peg_w/2 + peg_g, T - peg_l - 0.2, T + 1); }
module corner_short() {
  xs = -W/2 + T;                             // starts at the back of the long panel
  difference() { union() { rails(xs, W/2 - C + 1); post(1); box(xs, xs + 2.4, 0, W); } for (y = [0, W]) chamber(W/2, y, 1, y == 0 ? -1 : 1); }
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
else if (part == "pane") window_pane();
else if (part == "corner_long") corner_long();
else if (part == "corner_short") corner_short();
else if (part == "cap") cap();
