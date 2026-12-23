// Sagan's Blocks: SCENERY: eleven pieces that stand on, hang from or clip to the side of a cube. Smooth faceted shapes, no supports needed.
//
// Frame: millimetres. Origin = center of the underside of the base plate. The hanging spires print the same way up,
// plate on the bed, and turn over in use. Every piece fits the 20 mm footprint and uses at most 4 filaments.
// Corner magnets: four round pockets under the plate line up with the loose magnets in a cube's top corners. Glue one
// magnet in each. They need a base cube without a connector in its top.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// Sizes, magnet size and pocket positions come from the base cube
include <base-cube.scad>

/* [Scenery] */
// Which piece to make
piece = "cave_spires"; // [cave_spires, hanging_spires, frost_crystals, geode, snow_figure, snowy_fir, lichen_stones, flame_vent, round_steps, roof_lantern, wall_ladder, all]
// "assembled" = all colors; color_N = one filament's body (load them together as one object); cover = closes the magnet chambers, one per piece
part = "assembled"; // [assembled, color_1, color_2, color_3, color_4, cover]
// Chambers for loose magnets in the base plate
scenery_magnets = true;
// Thickness of the cover under the magnets (mm). It holds them in, so don't go below 0.8.
cover_t = 1.0; // [0.8:0.2:1.4]

/* [Hidden] */
cube_standalone = false;
corner_magnets = true;
side_1_top = "none"; side_2_north = "none"; side_3_east = "none"; side_4_south = "none"; side_5_west = "none"; lid_connector = "none";
c_rock = "#6f6a86"; c_ice = color_ice; c_white = color_white; c_navy = color_navy; c_coral = color_coral;
c_fir = "#2c8a86"; c_gem = color_mint; c_lichen = color_lime; c_flame = color_pink; c_yellow = color_signal;
sc_xy = (mag_xi + mag_xo) / 2;                 // magnet centers, straight over the ones in the cube
plate_t = ceil((cover_t + magnet_pocket + 0.8) / 0.2 - 0.001) * 0.2;     // base plate with its cover: whole 0.2 mm layers
rib = [16, 2.4, 1.2, 0.15];                    // rib on the cover that lines it up: length, width, height, gap around it

module slab(z0, z1, r = 1.5) hull() for (x = [-1, 1], y = [-1, 1]) translate([x*(S/2 - r), y*(S/2 - r), z0]) cylinder(r = r, h = z1 - z0, $fn = 24);
// The magnets are loose, like the ones in the cubes, so they turn to grab the magnets below. The cover closes all four chambers.
module plate() difference() {
  slab(cover_t, plate_t);
  if (scenery_magnets) for (x = [-1, 1], y = [-1, 1]) translate([x*sc_xy - magnet_pocket/2, y*sc_xy - magnet_pocket/2, cover_t - 1]) cube([magnet_pocket, magnet_pocket, magnet_pocket + 1]);
  translate([-rib[0]/2 - rib[3], -rib[1]/2 - rib[3], cover_t - 1]) cube([rib[0] + 2*rib[3], rib[1] + 2*rib[3], rib[2] + 1.2]);
}
module cover(p) difference() {
  union() { slab(0, cover_t); translate([-rib[0]/2, -rib[1]/2, cover_t - eps]) cube([rib[0], rib[1], rib[2] + eps]); }
  if (p == "wall_ladder") ladder_gaps();
}
// Everything here is kept short, with tips about 5 mm wide, so it stands up better to being stepped on.
// A spire: a five-sided cone in three steps with a blunt tip
module spire(x, y, h, r, turn = 0, n = 5) translate([x, y, plate_t - eps]) rotate(turn) {
  t = 2.9;   // tip radius (about 5 mm across)
  cylinder(r1 = r, r2 = max(t, r*0.86), h = h*0.3 + eps, $fn = n);
  translate([0, 0, h*0.3]) rotate(18) cylinder(r1 = max(t, r*0.8), r2 = max(t, r*0.68), h = h*0.35 + eps, $fn = n);
  translate([0, 0, h*0.65]) rotate(36) cylinder(r1 = max(t, r*0.62), r2 = t, h = h*0.35, $fn = n);
}
// A crystal: a six-sided prism leaning by a degrees, with a pointed end
module crystal(x, y, h, r, a = 0, dir = 0) intersection() {
  translate([x, y, plate_t - 1]) rotate([0, 0, dir]) rotate([0, a, 0]) {
    cylinder(r1 = r*0.85, r2 = r, h = h*0.72 + 1, $fn = 6);
    translate([0, 0, h*0.72 + 1 - eps]) cylinder(r1 = r, r2 = min(2.5, r*0.8), h = h*0.28, $fn = 6);
  }
  translate([-S/2, -S/2, plate_t - eps]) cube([S, S, 40]);
}
module ball(z, r, cut) translate([0, 0, z]) intersection() { sphere(r = r, $fn = 40); translate([-r, -r, -cut]) cube([2*r, 2*r, r + cut]); }
module stone(x, y, r, h, turn) translate([x, y, plate_t - eps]) rotate(turn) { cylinder(r1 = r, r2 = r*0.92, h = h*0.5 + eps, $fn = 7); translate([0, 0, h*0.5]) cylinder(r1 = r*0.92, r2 = r*0.55, h = h*0.5, $fn = 7); }

// Each piece: solid(k) for filament k. Earlier filaments give way to later ones (see body()).
function colors(p) =
  p == "cave_spires" || p == "hanging_spires" ? [c_rock] :
  p == "frost_crystals" ? [c_white, c_ice] : p == "geode" ? [c_navy, c_gem] :
  p == "snow_figure" ? [c_white, c_navy, c_coral] : p == "snowy_fir" ? [c_fir, c_white] :
  p == "lichen_stones" ? [c_rock, c_lichen] : p == "round_steps" ? [c_rock] : p == "wall_ladder" ? [color_honey] : p == "roof_lantern" ? [c_navy, c_yellow] : [c_navy, c_flame, c_yellow];

module solid(p, k) {
  if (p == "cave_spires") { plate(); spire(-2.5, 2.5, 15, 6); spire(5.2, 4.2, 9, 4, 20); spire(4.2, -4.6, 6, 4.4, 40); }
  else if (p == "hanging_spires") { plate(); spire(3, 3, 14, 5.8, 12); spire(-5, 4.6, 7, 4, 30); spire(-4, -4.4, 11, 4.8); }
  else if (p == "frost_crystals") {
    if (k == 0) plate();
    else { crystal(-0.5, 0.5, 15, 3.6); crystal(2, 1, 10, 3, 18, 40); crystal(-2, 1.5, 9, 3, 20, 160); crystal(0, -2, 9.5, 3, 18, 270); }
  }
  else if (p == "geode") {
    // a cracked bowl of rock with crystals inside
    if (k == 0) { plate(); difference() { translate([0, 0, plate_t - eps]) cylinder(r1 = 8.8, r2 = 9.6, h = 6, $fn = 9); translate([0, 0, plate_t]) cylinder(r1 = 6.4, r2 = 8.0, h = 6.1, $fn = 9);
      translate([0, -12, plate_t + 2.2]) rotate([0, 0, 20]) cube([9, 14, 12], center = false); } }
    else for (q = [[0, 0, 10.5, 3.2, 0, 0], [2.8, 1.6, 8, 2.6, 10, 30], [-2.8, 1.8, 8.5, 2.6, 10, 150], [-1.6, -3, 7.5, 2.6, 10, 240], [2.2, -2.8, 7, 2.6, 10, 310]]) crystal(q[0], q[1], q[2], q[3], q[4], q[5]);
  }
  else if (p == "snow_figure") {
    zb = plate_t + 4.8; zh = plate_t + 13.2; rb = 7; rh = 5.4;     // body and head
    if (k == 0) { plate(); ball(zb, rb, 4.81); ball(zh, rh, 3.8); }
    if (k == 1) {   // hat, eyes, buttons
      translate([0, 0, zh + 3.2]) { cylinder(r1 = 4.2, r2 = 5.6, h = 1.4, $fn = 40); translate([0, 0, 1.4 - eps]) cylinder(r = 5.6, h = 0.8, $fn = 40); translate([0, 0, 2.1]) cylinder(r1 = 3.9, r2 = 3.5, h = 3.09, $fn = 40); }
      intersection() { union() for (x = [-1.7, 1.7]) translate([x, 0, zh + 1.2]) rotate([90, 0, 0]) cylinder(d = 1.2, h = 9, $fn = 16);
        difference() { sphere_at(zh, rh + 0.2); sphere_at(zh, rh - 0.8); } }
      intersection() { union() for (z = [-1.2, 1.6]) translate([0, 0, zb + z]) rotate([90, 0, 0]) cylinder(d = 1.4, h = 9, $fn = 16);
        difference() { sphere_at(zb, rb + 0.2); sphere_at(zb, rb - 0.8); } }
    }
    if (k == 2) translate([0, 0, zh - 4.2]) cylinder(r1 = 4.9, r2 = 5.7, h = 1.6, $fn = 40);   // scarf
    if (k == 2) translate([0, -rh + 0.9, zh - 0.4]) hull() { translate([-0.9, 0, -0.9]) cube([1.8, 0.2, 1.8]); translate([-0.5, -1.8, 0.6]) cube([1, 0.1, 0.3]); translate([-0.9, 0, -1.7]) cube([1.8, 0.1, 0.1]); }   // nose, sloped underneath
  }
  else if (p == "snowy_fir") {
    // three eight-sided tiers; each skirt opens at 45 degrees or steeper, so nothing hangs in the air
    if (k == 0) { plate(); translate([0, 0, plate_t - eps]) cylinder(r1 = 5.2, r2 = 6.7, h = 1.5 + 2*eps, $fn = 8);
      for (i = [0:2]) translate([0, 0, plate_t + 1.5 + i*4.6]) rotate(i*22.5) { r = 8.6 - i*1.6; r2 = max(2.8, r - 4.4); w = 1.9; cylinder(r1 = r - w, r2 = r, h = w + eps, $fn = 8); translate([0, 0, w]) cylinder(r1 = r, r2 = r2, h = 5, $fn = 8); } }
    else for (i = [0:2]) translate([0, 0, plate_t + 1.5 + i*4.6]) rotate(i*22.5) { r = 8.6 - i*1.6; r2 = max(2.8, r - 4.4); q = i == 2 ? 2 : 1.2; translate([0, 0, 1.9 + q]) cylinder(r1 = r + (r2 - r)*q/5 + eps, r2 = r2 + eps, h = 5 - q, $fn = 8); }
  }
  else if (p == "lichen_stones") {
    if (k == 0) { plate(); stone(-3, 1.5, 6, 8, 10); stone(5.2, -3.8, 4, 5, 30); stone(5.6, 5.2, 3, 3.4, 0); }
    else {
      intersection() { stone(-3, 1.5, 6 + eps, 8 + eps, 10); translate([-12, -8, plate_t + 5.8]) cube([20, 20, 5]); }
      intersection() { stone(5.2, -3.8, 4 + eps, 5 + eps, 30); translate([0, -9, plate_t + 3.6]) cube([12, 12, 3]); }
    }
  }
  else if (p == "round_steps") round_steps();
  else if (p == "wall_ladder") wall_ladder();
  else if (p == "roof_lantern") translate([0, 0, k == 0 ? 0 : plate_t]) {
    // each filament has its own layers: foot, glowing eight-sided body, roof
    if (k == 0) { plate(); translate([0, 0, plate_t - eps]) cylinder(r = 6.4, h = 1.2 + eps, $fn = 8);
      translate([0, 0, plate_t + 8.6]) { cylinder(r1 = 5, r2 = 6.6, h = 1.6 + eps, $fn = 8); translate([0, 0, 1.6]) cylinder(r1 = 6.6, r2 = 2.9, h = 4.6 + eps, $fn = 8); translate([0, 0, 6.2]) cylinder(r1 = 2.9, r2 = 2.7, h = 2.2, $fn = 8); } }
    else difference() { translate([0, 0, 1.2]) cylinder(r = 5, h = 7.4, $fn = 8);
      for (a = [0:45:315]) rotate(a) translate([4.6, -0.4, 2.2]) cube([2, 0.8, 5.2]); }   // window bars
  }
  else if (p == "flame_vent") {
    if (k == 0) { plate(); difference() { translate([0, 0, plate_t - eps]) cylinder(r1 = 8.6, r2 = 6, h = 5, $fn = 8); translate([0, 0, plate_t + 1]) cylinder(r1 = 3.2, r2 = 5, h = 5, $fn = 8); } }
    // twisted flame tongues
    if (k == 1) translate([0, 0, plate_t + 1 - eps]) linear_extrude(height = 9, twist = 70, scale = 0.62, slices = 40) flame2d(4.4);
    if (k == 2) translate([0, 0, plate_t + 1 - eps]) linear_extrude(height = 12, twist = 95, scale = 0.85, slices = 40) flame2d(3.6);
  }
}
// Steps, one cube high: curved treads around the middle of the back edge
module round_steps() { plate(); translate([0, 0, plate_t - eps]) intersection() {
  linear_extrude(S) offset(r = 1.5, $fn = 24) square(S - 3, center = true);   // same outline as the plate
  translate([0, S/2, 0]) for (q = [[16, 10.8], [11.5, 15.4], [7, 20]]) cylinder(r = q[0], h = q[1] - plate_t + eps, $fn = 96);
} }
// Ladder: prints on its back and holds onto the side of a cube. The end gaps are half gaps, so ladders stack.
module ladder_gaps() for (i = [-1.5:1:1.5]) translate([-3.6, i*S/3 - 1.9, -1]) cube([7.2, 3.8, plate_t + 2]);
module wall_ladder() {
  pitch = S / 3;
  difference() { plate(); ladder_gaps(); }
  difference() { union() {
    for (x = [-6.6, 6.6]) translate([x, 0, plate_t - eps]) rotate([90, 0, 0]) cylinder(r = 1.8, h = S, center = true, $fn = 32);
    for (y = [-pitch, 0, pitch]) translate([0, y, plate_t - eps]) rotate([0, 90, 0]) cylinder(r = 1.2, h = 13.2, center = true, $fn = 24);
  } translate([-S, -S, plate_t - 5 - eps]) cube([2*S, 2*S, 5]); }
}
module sphere_at(z, r) translate([0, 0, z]) sphere(r = r, $fn = 40);
module flame2d(r) for (a = [0, 120, 240]) rotate(a) hull() { circle(r = r*0.55, $fn = 24); translate([r*0.72, 0]) circle(r = r*0.28, $fn = 16); }
// Filament k of a piece: later filaments win where two overlap
module body(p, k) difference() { solid(p, k); for (j = [k+1:1:len(colors(p))-1]) solid(p, j); }
module show(p) { color(colors(p)[0]) render() cover(p); show_top(p); }
module show_top(p) for (k = [0:len(colors(p))-1]) color(colors(p)[k]) render(convexity = 6) body(p, k);

all_pieces = ["cave_spires", "hanging_spires", "frost_crystals", "geode", "snow_figure", "snowy_fir", "lichen_stones", "flame_vent", "round_steps", "roof_lantern", "wall_ladder"];
if (piece == "all") for (i = [0:len(all_pieces)-1]) translate([(i % 4)*28, -floor(i/4)*32, 0]) show(all_pieces[i]);
else if (part == "assembled") show(piece);
else if (part == "cover") cover(piece);
else for (k = [1:4]) if (part == str("color_", k) && k <= len(colors(piece))) translate([0, 0, -cover_t]) body(piece, k - 1);     // stands on the bed
