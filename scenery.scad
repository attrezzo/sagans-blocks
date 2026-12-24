// Sagan's Blocks: SCENERY: eleven pieces that stand on, hang from or clip to the side of a cube, built from square blocks. No supports needed.
//
// Frame: millimetres. Origin = center of the underside of the base plate. The hanging spires print the same way up,
// plate on the bed, and turn over in use. Every piece fits the 20 mm footprint and uses at most 4 filaments.
// Corner magnets: four chambers in the plate line up with the loose magnets in a cube's top corners. Drop one magnet
// in each and glue the cover on. They need a base cube without a connector in its top.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// Sizes, magnet size and pocket positions come from the base cube
include <base-cube.scad>

/* [Scenery] */
// Which piece to make
piece = "cave_spires"; // [cave_spires, hanging_spires, frost_crystals, geode, snow_figure, snowy_fir, lichen_stones, flame_vent, block_steps, roof_lantern, wall_ladder, all]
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

module slab(z0, z1) translate([-S/2, -S/2, z0]) cube([S, S, z1 - z0]);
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
// All sizes below are in squares: 16 across the plate, 1.25 mm each, x to the right, y to the back, heights from the plate up.
q = S/16;
carve = 0.6;                                   // depth of carved details such as the snow figure's face
// Box from x0 to x1, y0 to y1 and level h0 to h1
module bx(b) { d = b[4] == 0 ? eps : 0; translate([b[0]*q - S/2, b[2]*q - S/2, plate_t + b[4]*q - d]) cube([(b[1] - b[0])*q, (b[3] - b[2])*q, (b[5] - b[4])*q + d]); }
module boxes(l) for (b = l) bx(b);
// A square box in the middle, w squares wide
function mid(w, h0, h1) = [8 - w/2, 8 + w/2, 8 - w/2, 8 + w/2, h0, h1];

// Each piece: solid(k) for filament k. Earlier filaments give way to later ones (see body()).
function colors(p) =
  p == "cave_spires" || p == "hanging_spires" ? [c_rock] :
  p == "frost_crystals" ? [c_white, c_ice] : p == "geode" ? [c_navy, c_gem] :
  p == "snow_figure" ? [c_white, color_charcoal, color_trail] : p == "snowy_fir" ? [c_fir, c_white] :
  p == "lichen_stones" ? [c_rock, c_lichen] : p == "block_steps" ? [c_rock] : p == "wall_ladder" ? [color_honey] : p == "roof_lantern" ? [c_navy, c_yellow] : [c_navy, c_flame, c_yellow];

module solid(p, k) {
  if (p == "cave_spires") { plate(); boxes([[1, 8, 8, 15, 0, 4], [2, 7, 9, 14, 4, 9], [2, 6, 10, 14, 9, 13], [10, 15, 9, 14, 0, 3], [11, 15, 10, 14, 3, 7],
    [9, 14, 1, 6, 0, 2], [9, 13, 2, 6, 2, 5], [2, 6, 2, 6, 0, 3]]); }
  else if (p == "hanging_spires") { plate(); boxes([[7, 14, 8, 15, 0, 4], [8, 13, 9, 14, 4, 8], [9, 13, 9, 13, 8, 12], [1, 6, 10, 15, 0, 2], [1, 5, 11, 15, 2, 5],
    [2, 8, 1, 7, 0, 3], [3, 7, 2, 6, 3, 9], [10, 15, 2, 6, 0, 3]]); }
  else if (p == "frost_crystals") { if (k == 0) plate(); else boxes([[6, 10, 6, 10, 0, 13], [2, 6, 8, 12, 0, 8], [10, 14, 9, 13, 0, 10], [8, 12, 2, 6, 0, 6], [3, 7, 3, 7, 0, 4]]); }
  else if (p == "geode") {
    // a square bowl of rock, broken open at the front, with crystals inside
    if (k == 0) { plate(); difference() { bx([2, 14, 2, 14, 0, 5]); bx([4, 12, 4, 12, 0, 6]); bx([5, 10, 1, 5, 2, 6]); bx([10, 12, 1, 5, 4, 6]); } }
    else boxes([[4, 12, 4, 12, 0, 2], [6, 10, 7, 11, 2, 9], [4, 8, 8, 12, 2, 6], [8, 12, 5, 9, 2, 7], [4, 8, 4, 8, 2, 4]]);
  }
  else if (p == "snow_figure") {
    // two blocks for the body, a head, a scarf and a hat. Eyes, mouth and buttons are carved, so every layer has one color.
    if (k == 0) { plate();
      difference() {
        boxes([mid(14, 0, 6), mid(10, 6, 12), mid(8, 13, 17)]);
        for (e = [[5, 15, 1], [10, 15, 1], [7, 14, 2]]) translate([e[0]*q - S/2, -4*q - 1, plate_t + e[1]*q]) cube([e[2]*q, 1 + carve, q]);      // eyes and mouth
        for (z = [8, 10]) translate([-q, -5*q - 1, plate_t + z*q]) cube([2*q, 1 + carve, q]);                                                   // buttons
      }
    }
    if (k == 1) boxes([mid(8, 17, 18), mid(6, 18, 20)]);     // hat
    if (k == 2) bx(mid(8, 12, 13));                          // scarf
  }
  else if (p == "snowy_fir") {
    // square tiers, each with a layer of snow on it
    if (k == 0) { plate(); boxes([mid(14, 0, 3), mid(12, 4, 6), mid(10, 7, 9), mid(8, 10, 12), mid(6, 13, 14)]); }
    else boxes([mid(14, 3, 4), mid(12, 6, 7), mid(10, 9, 10), mid(8, 12, 13), mid(6, 14, 16)]);
  }
  else if (p == "lichen_stones") {
    if (k == 0) { plate(); boxes([[1, 9, 7, 15, 0, 3], [2, 8, 8, 14, 3, 6], [9, 14, 2, 7, 0, 3], [11, 15, 10, 14, 0, 2], [2, 6, 2, 5, 0, 1]]); }
    else boxes([[2, 8, 8, 14, 6, 7], [3, 7, 9, 13, 7, 8], [9, 14, 2, 7, 3, 4]]);
  }
  else if (p == "block_steps") { plate();        // one cube high; the steps go up from three sides
    for (s = [[1, 3, 10.8], [3, 7, 15.4], [5, 11, 20]]) translate([s[0]*q - S/2, s[1]*q - S/2, plate_t - eps]) cube([S - 2*s[0]*q, S - s[1]*q, s[2] - plate_t + eps]); }
  else if (p == "wall_ladder") wall_ladder();
  else if (p == "roof_lantern") {
    // each filament has its own layers: foot, glowing body with carved panes, stepped roof
    if (k == 0) { plate(); boxes([mid(10, 0, 1), mid(8, 7, 9), mid(6, 9, 11), mid(4, 11, 12)]); }
    else difference() { bx(mid(8, 1, 7));
      for (a = [0:90:270], x = [-3, 1]) rotate(a) translate([x*q, -4*q - 1, plate_t + 2*q]) cube([2*q, 1 + carve, 4*q]); }
  }
  else if (p == "flame_vent") {
    // a square crater with flames; above the rim the color changes only between layers
    if (k == 0) { plate(); difference() { union() { bx(mid(12, 0, 2)); bx(mid(10, 2, 4)); } bx(mid(6, 1, 5)); } }
    if (k == 1) boxes([mid(6, 1, 5), [5, 9, 7, 11, 5, 7], [7, 11, 5, 9, 5, 7]]);
    if (k == 2) boxes([[5, 9, 7, 11, 7, 9], [7, 11, 5, 9, 7, 12]]);
  }
}
// Ladder: prints on its back and holds onto the side of a cube. The end gaps are half gaps, so ladders stack.
module ladder_gaps() for (i = [-1.5:1:1.5]) translate([-3.6, i*S/3 - 1.55, -1]) cube([7.2, 3.1, plate_t + 2]);
module wall_ladder() {
  pitch = S / 3;
  difference() { plate(); ladder_gaps(); }
  for (x = [-6*q, 6*q]) translate([x - q, -S/2, plate_t - eps]) cube([2*q, S, 2*q]);
  for (y = [-pitch, 0, pitch]) translate([-5*q - eps, y - q, plate_t - eps]) cube([10*q + 2*eps, 2*q, q]);
}
// Filament k of a piece: later filaments win where two overlap
module body(p, k) difference() { solid(p, k); for (j = [k+1:1:len(colors(p))-1]) solid(p, j); }
module show(p) { color(colors(p)[0]) render() cover(p); show_top(p); }
module show_top(p) for (k = [0:len(colors(p))-1]) color(colors(p)[k]) render(convexity = 6) body(p, k);

all_pieces = ["cave_spires", "hanging_spires", "frost_crystals", "geode", "snow_figure", "snowy_fir", "lichen_stones", "flame_vent", "block_steps", "roof_lantern", "wall_ladder"];
if (piece == "all") for (i = [0:len(all_pieces)-1]) translate([(i % 4)*28, -floor(i/4)*32, 0]) show(all_pieces[i]);
else if (part == "assembled") show(piece);
else if (part == "cover") cover(piece);
else for (k = [1:4]) if (part == str("color_", k) && k <= len(colors(piece))) translate([0, 0, -cover_t]) body(piece, k - 1);     // stands on the bed
