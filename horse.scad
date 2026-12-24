// Sagan's Blocks: Horse: two 20 mm blocks long, neck and head in one part with the front block, on four separate legs with one magnet in the top of each.
// ASSEMBLY: glue both lids shut with super glue once the magnets are in (the snap alone is not enough: every pull at the joint pulls on
// the rear block's lid), and glue the cover over the magnet in each leg. The glue is all that keeps the magnets in, so don't leave it out.
// This file also makes the legs of the cow, which are the same part. The other animals are in animals.scad.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
// (the patterns come first, because the base block reads them while it sets itself up)
include <animal-settings.scad>
include <horse-patterns.scad>
include <base-cube.scad>

/* [Animal] */
// Which block to make (used by every part except the animal preview and the leg parts)
block = "horse_front"; // [horse_front, horse_rear]
// What to render. shell_color_N = one filament's body of the shell (load them together as one object); lid; magnet_cap; leg_color_1 (leg) and leg_color_2 (hoof) = one leg; magnet_cover = closes the magnet in a leg.
part = "assembled"; // [assembled, exploded, plate, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, magnet_cap, section, leg_color_1, leg_color_2, magnet_cover, leg_assembled]

/* [Legs of the horse and the cow] */
// (leg_w and leg_h are in animal-settings.scad, because the cow needs them too)
// Height of the hoof, printed in the second color (mm)
hoof_h = 3.75; // [2.5:0.25:4.5]

// Depth of the eyes and nostrils (mm)
eye_depth = 1.0; // [0.4:0.1:1.2]

/* [Horse head] */
// Neck and head of the horse, in squares of 1.25 mm (the neck's back is level with the back of its block, so it all prints without support)
neck_deep = 11; // [8:1:14]
head_long = 20; // [16:1:21]

/* [Magnetic connectors] */
// Connector holes, as in the base block. With "none" everywhere, all eight corners get a magnet.
side_1_top = "none"; // [none, male, female]
side_2_north = "none"; // [none, male, female]
side_3_east = "none"; // [none, male, female]
side_4_south = "none"; // [none, male, female]
side_5_west = "none"; // [none, male, female]
lid_connector = "none"; // [none, male, female]

/* [Hidden] */
block_check = false;
two_lids = false;
face_color_depth = 0.4;    // how deep the face colors go (mm), whole layers
function an() = [for (b = animal_blocks) if (b[0] == block) b][0];
function an_colors() = [for (a = animal_colors) if (a[0] == an()[1]) a[1]][0];
function an_n() = an()[3];
function an_band() = an()[4];
function blank() = [for (r = [0:15]) "................"];
// Colors this block uses: its face colors, or the main color and the last one for a band along the bottom
function an_slots() = an_band() > 0 ? [an_colors()[0], an_colors()[len(an_colors())-1]] : [for (i = [0:an_n()-1]) an_colors()[i]];

// These replace the base block's own versions.
function pattern(b) =
  assert(an() != undef, str("Unknown animal block: ", block))
  let(one = [for (r = [0:15]) "0000000000000000"])
  [an_slots(), an()[5] ? 1 : 0, 0, an_band() > 0 ? 1 : 0, one, one, an()[8], blank(), blank(), true];
module side_texture_cuts() {
  sides = [for (pf = pix_faces) if (pf[0] == "side") pf];
  for (i = [0:3]) for (lv = ["@", "#", "-"]) for (r = [0:15]) for (c0 = run_starts(an()[9][i], r, lv)) {
    L = run_len(an()[9][i], r, c0, lv); pf = sides[i];
    world_box(frame_box(pf[2], pf[3], pf[4], pf[1],
      [-S/2 + c0*pxs - eps, S/2 - (r+1)*pxs - eps, -1], [-S/2 + (c0+L)*pxs + eps, S/2 - r*pxs + eps, lv == "@" ? eye_depth : lvl_depth("side", lv)]));
  }
}
// Color k of the bed side; each color grows by a different hair, so corners never meet in one point
module face_color(k) translate([0, 0, S - face_color_depth]) linear_extrude(face_color_depth + 1) offset(delta = 0.024 - 0.007*k) map2d(an()[7], str(k), false);
module slot_region(k) {
  if (block == "horse_front") horse_color(k);
  else if (an_band() > 0) translate([-S, -S, -1]) cube([2*S, 2*S, an_band()*pxs + 1]);
  else if (an()[5] && k == 1) translate([-S, -S, S - top_thickness]) cube([2*S, 2*S, S]);   // the whole bed side, through the full thickness
  else face_color(k);
}
module shell_slot(k) {
  if (k == 0) difference() { shell_textured(); for (j = [1:1:len(slots)-1]) slot_region(j); }
  else difference() { intersection() { shell_textured(); slot_region(k); } for (j = [k+1:1:len(slots)-1]) slot_region(j); }
}

// ---- Horse: neck and head grow out of the front block. Drawn in the block's print frame: +Y = up on the animal, +Z = its rear, bed at z = S.
module hbox(x0, x1, up0, up1, back0, back1) translate([-S/2 + x0*pxs, S/2 + up0*pxs, S - back1*pxs]) cube([(x1-x0)*pxs, (up1-up0)*pxs, (back1-back0)*pxs]);
module horse_head() {
  hbox(3, 13, -0.4, 14, 0, neck_deep);                                  // neck
  hbox(3, 13, 7, 14, 0, head_long);                                     // head
  for (x = [3, 11]) hbox(x, x+2, 14 - eps, 16, 0, 4);                   // ears
}
module horse_holes() {                                                  // eyes on the sides and nostrils: holes; the eyes get a black lining in horse_color
  for (x = [2, 12.2]) hbox(x, x + 1.8, 10, 12, head_long - 7, head_long - 5);
  for (x = [4, 11]) hbox(x, x+1, 8, 9, head_long - 0.8, head_long + 1);
}
module horse_color(k) {
  if (k == 1) hbox(6, 10, 0.02, 15, -1, face_color_depth/pxs);           // mane down the back of the neck
  if (k == 1) hbox(3, 13, 9.99, 12.01, head_long - 7.01, head_long - 4.99);       // black bar right through the head for both eyes
  if (k == 2) hbox(7, 9, 10, 15, head_long - face_color_depth/pxs, head_long + 1);   // blaze on the nose
}
module shell_textured() difference() {
  union() { shell_solid(); if (block == "horse_front") horse_head(); }
  difference() { if (texture_on) texture_cuts(); mag_flat_zones(); }
  if (block == "horse_front") horse_holes();
}

// Magnets only where the horse's parts meet: the joint and the two bottom corners at the legs (+Y is up on the animal)
function mag_wanted(c) = corner_magnets && !(c[1] > 0 && c[2] == (block == "horse_front" ? -1 : 1));

// ---- Leg: printed standing on its hoof, one color change. One magnet in the top, dropped in from above and closed with a glued cover that rests on two sides of the pocket, right out to the inner faces of the leg.
// Drawn for the +X +Y corner of a block; the magnet sits exactly where the corner magnet of a block sits.
leg_x0 = S/2 - leg_w;                     // inner side of the leg
assert(mag_xi - 1 - leg_x0 >= 0.8, "Leg too thin for this magnet: raise leg_w");
module leg_all() difference() {
  mag_sq(leg_x0, S/2, 0, leg_h);
  mag_sq(mag_xi, mag_xo, leg_h - mag_off_bed - magnet_pocket, magnet_pocket + 1);
  translate([-1, -1, 0]) mag_sq(leg_x0, mag_xo + 1, leg_h - mag_off_bed, 2);
}
module leg_part(k) translate([-leg_x0, -leg_x0, 0]) intersection() { leg_all(); translate([0, 0, k == 2 ? -1 : hoof_h]) cube([S, S, k == 2 ? hoof_h + 1 : leg_h]); }
leg_colors = [an_colors()[0][1], [for (a = animal_colors) if (a[0] == an()[1]) a[2]][0][1]];
module magnet_cover() cube([mag_xo - leg_x0 - 0.1, mag_xo - leg_x0 - 0.1, mag_off_bed]);

cube_standalone = !(part == "leg_color_1" || part == "leg_color_2" || part == "magnet_cover" || part == "leg_assembled");
if (part == "leg_color_1") leg_part(1);
if (part == "leg_color_2") leg_part(2);
if (part == "magnet_cover") magnet_cover();
if (part == "leg_assembled") for (k = [1, 2]) color(leg_colors[k-1]) render() leg_part(k);
