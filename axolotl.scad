// Sagan's Blocks: Axolotl: a small one-piece animal, smaller than one 20 mm block, so it has no blocks and no magnets.
// It prints flat on its belly without support. Everything above the head is one color, so the gill tips cost a single color change.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Axolotl] */
// What to render. color_N = one filament's part (load them together as one object).
part = "assembled"; // [assembled, color_1, color_2, color_3]
// Color of the animal, for the picture only
look = "pink"; // [pink, gold, blue, brown]
// Size of everything (1 = 17 mm long)
size = 1; // [0.8:0.05:1.15]

/* [Hidden] */
eps = 0.01;
looks = [["pink", "#f2a9bd", "#c8406f"], ["gold", "#f0c33c", "#c9741f"], ["blue", "#6f8fe0", "#e0762a"], ["brown", "#7a5a44", "#4a3428"]];
c = [for (l = looks) if (l[0] == look) l][0];
head_z = 4;                       // top of the head; everything above it has the second color
// X across, Y from the nose (0) to the tail, Z up
module b(x0, x1, y0, y1, z0, z1) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
module both() for (s = [0, 1]) mirror([s, 0, 0]) children();
module shape() difference() {
  union() {
    b(-4.5, 4.5, 0, 5, 0, head_z);                           // head
    b(-2.5, 2.5, 5 - eps, 11.2, 0, 3);                       // body
    b(-1.4, 1.4, 11.2 - eps, 13.6, 0, 3);                    // tail root
    b(-0.9, 0.9, 9, 11, 3 - eps, 4); b(-0.9, 0.9, 11 - eps, 16, 0, 5.4); b(-0.9, 0.9, 16 - eps, 17, 0, 4);      // tail fin
    both() {
      b(4.5 - eps, 7.4, 3.2, 5, 0, 3);                       // gills: a low web with three upright fingers
      b(6, 7.4, 3.2, 5, 0, 5); b(3.8, 5.2, 3.2, 5, 0, 6); b(1.6, 3, 3.2, 5, head_z - eps, 6.8);
      b(2.5 - eps, 4.6, 5.8, 7.4, 0, 1.2); b(2.5 - eps, 4.6, 9.2, 10.8, 0, 1.2);                                 // legs
    }
  }
  b(-2, 2, -1, 0.5, 1.4, 2);                                 // mouth
  both() { for (y = [7.8, 8.8]) b(2.1, 3, y, y + 0.5, 1.4, 4); b(0.6, 1, 12.2, 12.8, 3.2, 6); b(0.6, 1, 14, 14.6, 1, 6); }   // carved lines on body and fin
}
module eyes() both() b(3.1, 5, -1, 1.4, head_z - 0.8, head_z + 0.001);
module region(k) {
  if (k == 2) b(-20, 20, -5, 30, head_z + 0.002, 20);      // a hair above the head, so no flat sheet is left on it
  if (k == 3) eyes();
}
module body(k) scale(size) {
  if (k == 1) difference() { shape(); region(2); region(3); }
  else intersection() { shape(); region(k); }
}
if (part == "assembled") for (k = [1:3]) color(k == 3 ? "#26211f" : c[k]) render() body(k);
for (k = [1:3]) if (part == str("color_", k)) body(k);
