// Sagan's Blocks: Wolf and dog: two parts each, a front and a rear, that snap together with two magnets per part in the middle of the body.
// Slimmer than a block and standing on four real legs. Both parts print standing on their feet without support: everything that
// sticks out starts with a 45 degree slope. The dog's paws and collar fill whole layers, so only the faces mix colors.
// The wolf has long thin legs, a thick mane, a wide head with small square ears and a straight tail.
// The magnets sit side by side in the joint. They do not follow the block grid.
// ASSEMBLY: the magnets are fixed, so they go in the right way round. Stack them all into one rod and put a dot on the same end of each.
// Look at the joint of a half with its back up: in the right pocket (with a + on its floor) the dot faces you, in the left pocket it faces
// away. The same for front and rear. Finish the front half first: a drop of super glue under each magnet, glue on the whole back of a
// joint plate (part = plate, two per animal, printed flat side down), press it on (the ends of the magnets fit into its two round
// recesses) and let it dry. Put the rear magnets in without glue, pinch the plate on and hold the front against it, both backs up: it has
// to pull. Then glue the rear. Never hold two halves together without their plates: the magnets jump out.
// The plate is all that keeps the magnets in, so glue it all the way around before a child gets the toy.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).
include <settings.scad>

/* [Wolf and dog] */
// Which animal
animal = "wolf"; // [wolf, dog]
// What to render. front_color_N / rear_color_N = one filament's part of that half (load them together as one object); plate = closes both magnet pockets of a half, glued on, two per animal.
part = "assembled"; // [assembled, front_color_1, front_color_2, front_color_3, front_color_4, rear_color_1, rear_color_2, plate]

/* [Hidden] */
eps = 0.01;
dog = animal == "dog";
colors = [dog ? "#b98450" : "#d3d0cc", dog ? "#f1dcb4" : "#c8a77e", "#26211f", "#c0342c"];
// Frame of each half: X across, Y from the joint (0) to the nose or the tail, Z up from the ground
back_z = 15.6;                    // height of the back
belly_z = 8.8;                    // underside at the joint
leg_y0 = 6; leg_y1 = 11;          // back and front edge of a leg
waist = 5.8; chest = 6.6;         // half widths
paw_z = 1.6;                      // the paws have their own color up to here
neck_y = 13; tip_y = 16.8; face_y = 13.8;
collar_z = [back_z, 17];
head_top = 26.6; snout_top = 23.6;
module b(x0, x1, y0, y1, z0, z1) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
module both() for (s = [0, 1]) mirror([s, 0, 0]) children();
module side(x0, x1, p) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) polygon(p);        // outline in Y/Z
module bump(x0, x1, y0, y1, z0, z1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0)         // grows out sideways, 45 degrees below
  polygon([[x0, z0], [x1, z0 + x1 - x0], [x1, z1 - (x1 - x0)/2], [x0, z1]]);
module notch(x, y, z, h = 1.8) both() b(x - 0.4, x + 5, y, y + 0.8, z, z + h);                               // carved fur on the sides

// ---- magnets: two pockets in each half, closed by one plate over the whole joint
plate_t = 1.0; skin = magnet_wall;     // thickness of the plate, and what is left of it in front of a magnet
mag_x = 2.8; mag_z = dog ? 11.8 : 14;  // middle of a pocket
hole = magnet_diameter + 0.3;          // a snug round hole
assert(mag_x + hole/2 + 0.8 < waist && hole/2 + 0.6 < mag_x && magnet_thickness < 4, "The magnet is too big for the wolf and the dog: they are drawn for 3 x 2 mm magnets");
module magnet_cut() {
  both() translate([mag_x, 0, mag_z]) rotate([-90, 0, 0]) translate([0, 0, -1]) cylinder(d = hole, h = 1 + skin + magnet_thickness + 0.1, $fn = 48);
  for (a = [0, 90]) translate([mag_x, skin + magnet_thickness, mag_z]) rotate([0, a, 0]) cube([2, 1.2, 0.6], center = true);     // the +
}
// The plate is the first plate_t of a half, cut from the same outline (front and rear are alike there). Drawn standing, like the halves.
module joint_plate() {
  difference() {
    side(-waist, waist, dog ? [[0, belly_z], [plate_t, belly_z - plate_t], [plate_t, back_z], [0, back_z]] : [[0, w_belly], [plate_t, w_belly - plate_t], [plate_t, w_back], [0, w_back]]);
    both() translate([mag_x, skin, mag_z]) rotate([-90, 0, 0]) cylinder(d = hole, h = 5, $fn = 48);
  }
}
module without_plate() difference() { children(); b(-30, 30, -10, plate_t, -1, 60); }
module legs(paw0, paw1) both() {
  b(2.2, chest, leg_y0, leg_y1, 0, 9);
  difference() { b(1.9, chest + 0.3, paw0, paw1, 0, paw_z); for (x = [3.4, 5.1]) b(x, x + 0.5, paw1 > leg_y1 ? paw1 - 1 : paw0 - 1, paw1 > leg_y1 ? paw1 + 1 : paw0 + 0.9, -1, 9); }
}
belly = [[0, belly_z], [leg_y0, belly_z - leg_y0]];
module front_shape() { if (dog) dog_front(); else wolf_front(); }
module rear_shape() { if (dog) dog_rear(); else wolf_rear(); }
module dog_front() difference() {
  union() {
    side(-waist, waist, concat(belly, [[leg_y1, belly_z - leg_y0], [leg_y1, 6.4], [neck_y, 8.4], [neck_y, back_z], [0, back_z]]));
    both() side(waist - eps, chest, [[3, 6.6], [leg_y0, 3.6], [leg_y1, 3.6], [leg_y1, 6.4], [neck_y - 0.6, 7.8], [neck_y - 0.6, back_z - 0.8], [3, back_z - 0.8]]);
    legs(leg_y0, 12.4);
    // neck and head
    nw = dog ? 4.4 : 5.6; ny = dog ? 5.4 : 3.6;
    b(-nw, nw, ny, neck_y, back_z - eps, dog ? 18 : 18.6);
    if (dog) b(-5, 5, ny - 0.5, neck_y, collar_z[0] - eps, collar_z[1]);
    side(-4.8, 4.8, [[5, 17], [neck_y, 17], [face_y, 17.8], [face_y, head_top], [5, head_top]]);
    side(-2.6, 2.6, [[neck_y, 17], [tip_y, 17 + tip_y - neck_y], [tip_y, snout_top], [neck_y, snout_top]]);
    if (dog) both() { bump(4.8 - eps, 6.5, 7, 11, 18.6, 26.4); }                                                // hanging ears
    else both() { b(1.6, 4.8, 7.2, 10, head_top - eps, 28); b(2.2, 4.8, 7.2, 9.8, head_top, 29.2); b(2.9, 4.8, 7.2, 9.6, head_top, 30.4); bump(4.8 - eps, 5.8, 6, 10.4, 18, 22.6); }      // upright ears, cheek fur
  }
  magnet_cut();
  // 45 degrees below the head where it is wider than the dog's neck
  if (dog) both() translate([0, 20, 0]) rotate([90, 0, 0]) linear_extrude(20) polygon([[4.4, 17], [5.4, 17], [5.4, 18]]);
  b(-3, 3, tip_y - 0.5, 20, 21.6, 22);                                                                      // mouth
  if (dog) { both() b(6.1, 8, 8.2, 9.8, 20.6, 24); notch(chest, 5, 9, 2.4); notch(chest, 5.8, 9.6, 3); notch(chest, 6.6, 9, 2.4); both() b(1.4, 2.6, 7, 9, head_top - 0.5, 40); }
  else {
    both() b(2.7, 4, 9.1, 12, head_top + 0.6, 28.8);                                                             // inside of the ears
    for (q = [[4.2, 10.4], [6.2, 12.2], [8, 9.8], [9.8, 11.6], [11.4, 9]]) notch(chest, q[0], q[1]);
    for (q = [[5, 16.4], [7.4, 15.9], [9.8, 16.6]]) notch(5.6, q[0], q[1], 1.6);
    b(-0.5, 0.5, 5.8, 8, head_top - 0.5, 40);
  }
}
module dog_rear() difference() {
  union() {
    side(-waist, waist, concat(belly, [[leg_y1, belly_z - leg_y0], [leg_y1, 6], [12.6, 7.6], [12.6, back_z - 0.8], [11.8, back_z], [0, back_z]]));
    both() side(waist - eps, chest, [[4, 5.6], [leg_y0, 3.6], [leg_y1, 3.6], [leg_y1, 6], [12, 7], [12, 13], [10.8, 14.2], [6, 14.2], [4, 12.2]]);         // thighs
    legs(4.8, leg_y1);
    if (dog) side(-2.1, 2.1, [[12, 9], [16, 13], [16, 19.6], [12.1, 19.6], [12.1, back_z - 0.8], [12, back_z - 0.8]]);            // tail up
    else { side(-1.8, 1.8, [[11.8, 6.8], [15.8, 10.8], [16.2, 14.4], [15, 15.4], [12, 15.4]]); }                      // bushy tail, hanging
  }
  magnet_cut();
  if (dog) { notch(chest, 7, 9, 2.4); notch(chest, 7.8, 9.6, 3); notch(chest, 8.6, 9, 2.4); }
  else {
    for (q = [[5.4, 10.4], [7.2, 8], [8.6, 11.4], [10.4, 9]]) notch(chest, q[0], q[1]);
    both() for (q = [[13.4, 11.4], [14.8, 12.4]]) b(1.4, 3, q[0], q[0] + 0.7, q[1], q[1] + 1.8);
    for (q = [[-3.4, 3], [1.6, 4.6], [-1.6, 7], [3, 8.6]]) b(q[0], q[0] + 0.9, q[1], q[1] + 1.8, back_z - 0.5, 40);
  }
}
// ---- wolf
w_back = 18.6; w_belly = 10.8;    // back and underside at the joint
w_leg = [6, 10];                  // back and front edge of a leg
w_face = 16; w_nose = 19.4;       // front of the head and of the snout
w_top = 25.6; w_snout = 21.8;     // top of the head and of the snout
module w_legs() both() { b(1.8, 5.8, w_leg[0], w_leg[1], 0, 11); b(1.6, 6, w_leg[0] - 0.4, w_leg[1] + 1, 0, 1.4); }
module wolf_front() difference() {
  union() {
    side(-waist, waist, [[0, w_belly], [w_leg[0], w_belly - w_leg[0]], [w_leg[1], w_belly - w_leg[0]], [w_leg[1], 7.5], [12.6, 10.1], [12.6, w_back], [0, w_back]]);
    both() intersection() { bump(waist - eps, 7.4, 1.6, 12.6, 8.2, 22.2); side(0, 20, [[1.6, 9.2], [w_leg[0], 4.8], [12.6, 10.1], [12.6, 21.8], [1.6, 21.8]]); }        // mane, its upper edge cut flat
    b(-waist, waist, 1.6, 12.6, w_back - eps, 21.4);
    w_legs();
    side(-5.2, 5.2, [[9.6, 12], [12.6, 12], [w_face, 12 + w_face - 12.6], [w_face, w_top], [9.6, w_top]]);                   // head
    side(-2.6, 2.6, [[12.6, 12], [w_nose, 12 + w_nose - 12.6], [w_nose, w_snout], [12.6, w_snout]]);                      // snout
    both() b(1.7, 5.2, 10.2, 13.6, w_top - eps, w_top + 2.8);                                                              // ears
  }
  magnet_cut();
  b(-3, 3, w_nose - 0.5, 30, 19.4, 19.8);                      // mouth
  both() { b(2.7, 4.2, 13.2, 14.4, w_top + 0.6, w_top + 2.2); }  // inside of the ears
  for (q = [[2.6, 13], [4.4, 16.4], [5.8, 11.6], [7.4, 14.6], [9.2, 17.6], [10.6, 12.8]]) notch(7.4, q[0], q[1], 2.2);   // mane
  for (q = [[-4.6, 3], [-1.4, 4.6], [2.2, 2.8], [4, 5.6], [-3.6, 6.4]]) b(q[0], q[0] + 0.9, q[1], q[1] + 2, 20.9, 23);
}
module wolf_rear() difference() {
  union() {
    side(-waist, waist, [[0, w_belly], [w_leg[0], w_belly - w_leg[0]], [w_leg[1], w_belly - w_leg[0]], [w_leg[1], 8], [12, 10], [12, w_back], [0, w_back]]);
    w_legs();
    side(-2.3, 2.3, [[11.5, 11.2], [18.8, 18.5], [18.8, 21.4], [16, 21.4], [11.5, 16.9]]);              // tail, straight and raised
  }
  magnet_cut();
  for (q = [[5.5, 14.6], [7, 12], [8.6, 15.4], [10.2, 12.6]]) notch(waist, q[0], q[1], 2);
  for (q = [[-3.6, 3], [1.8, 4.4], [-1.2, 7], [3.2, 8.4]]) b(q[0], q[0] + 0.9, q[1], q[1] + 2, w_back - 0.5, 40);
}
module paws() if (dog) b(-20, 20, -5, 30, -1, paw_z);
module front_zone(k) {
  if (dog) {
    if (k == 2) { paws(); b(-2.61, 2.61, face_y + 0.001, 30, 19.4, 22.4); }                                 // paws and muzzle
    if (k == 3) { b(-1.5, 1.5, tip_y - 1.2, 30, 22.4, snout_top + 0.001); both() b(2.85, 4.4, face_y - 0.8, 30, 22.8, 24); }         // nose and eyes
    if (k == 4) b(-20, 20, -5, 30, collar_z[0] + 0.002, collar_z[1]);     // a hair above the back, so no flat sheet is left on it
  } else {
    if (k == 2) b(-2.61, 2.61, w_face + 0.001, 30, 17.6, 20.4);                                               // muzzle
    if (k == 3) { b(-1.4, 1.4, w_nose - 1.2, 30, 20.4, w_snout + 0.001); both() b(3.2, 4.6, w_face - 0.8, 30, 20.8, 22.2); }         // nose and eyes
  }
}
nf = dog ? 4 : 3;
nr = dog ? 2 : 1;
module front(k) without_plate() { if (k == 1) difference() { front_shape(); for (j = [2:nf]) front_zone(j); } else if (k <= nf) intersection() { front_shape(); front_zone(k); } }
module rear(k) without_plate() { if (k == 1) difference() { rear_shape(); paws(); } else intersection() { rear_shape(); paws(); } }
if (part == "assembled") {
  for (k = [1:nf]) color(colors[k - 1]) render() front(k);
  for (k = [1:nr]) color(colors[k - 1]) render() mirror([0, 1, 0]) rear(k);
  color(colors[0]) render() { joint_plate(); mirror([0, 1, 0]) joint_plate(); }
}
for (k = [1:4]) { if (part == str("front_color_", k)) front(k); if (part == str("rear_color_", k) && k <= nr) rear(k); }
if (part == "plate") rotate([90, 0, 0]) joint_plate();
