// Sagan's Blocks: Small animals: frog, lizard and chicken. One piece each, no magnets. The chicken is as big as one 20 mm block, the others are smaller.
// They print standing as they are, without support. The dark color of frog and lizard and the chicken's yellow legs fill whole layers,
// so only the chicken's face has layers with more than one color.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Small animal] */
// Which animal
animal = "frog"; // [frog, lizard, chicken]
// What to render. color_N = one filament's part (load them together as one object).
part = "assembled"; // [assembled, color_1, color_2, color_3, color_4]
// Body color, for the picture only
look = "green"; // [green, orange, teal, sand, white, brown]
// Size of everything
size = 1; // [0.8:0.05:1.2]

/* [Hidden] */
eps = 0.01;
looks = [["green", "#6da53c"], ["orange", "#d9803a"], ["teal", "#2f9a90"], ["sand", "#d3b67c"], ["white", "#eeeeea"], ["brown", "#8a5a36"]];
body_c = [for (l = looks) if (l[0] == look) l[1]][0];
colors = [body_c, animal == "chicken" ? "#e8ac2c" : "#26211f", "#c0342c", "#26211f"];
// X across, Y from the nose (0) to the tail, Z up
module b(x0, x1, y0, y1, z0, z1) translate([x0, y0, z0]) cube([x1 - x0, y1 - y0, z1 - z0]);
module both() for (s = [0, 1]) mirror([s, 0, 0]) children();

// ---- frog: wide mouth, eyes on top of the head, folded hind legs
frog_eye = [5.8, 7];              // the dark band of the eyes, from and to this height
module frog() difference() {
  union() {
    b(-5, 5, 0, 8, 0, 5);                                    // head and body
    b(-4, 4, 8 - eps, 11, 0, 3.8);                           // lower back
    both() {
      b(2.2, 5.4, 1, 4.2, 0, 7.8);                           // eyes
      b(5 - eps, 6.8, 2.2, 4.2, 0, 2.6); b(4.6, 8, 0, 4.2, 0, 1);            // front leg and foot
      b(4 - eps, 7.2, 6, 11.6, 0, 3.4); b(4.6, 8.4, 5, 8, 0, 1);            // folded hind leg and foot
    }
  }
  for (s = [-1, 1]) for (y = [0.8, 1.9]) b(s*7.7 - 0.7, s*7.7 + 0.7, y + 0.1, y + 0.6, -1, 2);        // toes
  for (s = [-1, 1]) for (y = [5.8, 6.8]) b(s*8.1 - 0.6, s*8.1 + 0.6, y, y + 0.5, -1, 2);
  b(-6, 6, -1, 0.4, 2.8, 3.2); both() b(4.6, 6, -1, 1, 2.8, 3.2);            // mouth
  both() b(0.6, 1.2, -1, 0.4, 4.2, 6);                       // nostrils
  b(-1, 1, 3, 4.6, 4.4, 9); b(-3.2, -1.4, 5.6, 7, 4.4, 9); b(1.2, 3.4, 6, 7.2, 4.4, 9);                // spots, carved in
  b(-0.8, 1, 8.8, 10, 3.2, 9); both() b(5, 6.2, 8, 9.6, 2.8, 9);
}
// ---- lizard: long body, bent tail, eyes and back crest share the dark color
lizard_top = 3;
module lizard() difference() {
  union() {
    b(-2.4, 2.4, 0, 4.4, 0, lizard_top); b(-1.6, 1.6, -1, eps, 0, 2.2);      // head and snout
    b(-1.8, 1.8, 4.4 - eps, 5.4, 0, lizard_top);             // neck
    b(-2.6, 2.6, 5.4 - eps, 11.8, 0, lizard_top);            // body
    b(-1.6, 1.6, 11.8 - eps, 14, 0, lizard_top); b(-0.4, 2.4, 13.6, 16, 0, lizard_top); b(1, 3.4, 15.6, 18.2, 0, 2.4);        // tail, bending away
    both() {
      b(1.2, 2.6, 1.6, 3.2, 0, 4);                           // eyes
      b(2.4, 5.6, 6, 7.4, 0, 1.4); b(4.4, 6.2, 4.6, 7.4, 0, 1);              // front leg and foot
      b(2.4, 5.6, 9.8, 11.4, 0, 1.4); b(4.4, 6.2, 9.8, 12.8, 0, 1);          // hind leg and foot
    }
    for (y = [5.8, 7.8, 9.8]) b(-0.7, 0.7, y, y + 1.2, lizard_top - eps, 4);  // crest
    b(-0.7, 0.7, 12, 13.2, lizard_top - eps, 3.8); b(0.3, 1.7, 14.2, 15.4, lizard_top - eps, 3.6);
  }
  both() for (y = [6.6, 8.4, 10.2]) b(1.4, 3, y, y + 0.6, 2.2, 5);           // scale bands, carved in
  both() b(5.1, 5.5, 4, 5.4, -1, 2); both() b(5.1, 5.5, 12, 13, -1, 2);      // toes
  b(-3, 3, -2, -0.6, 1, 1.4);                                // mouth
}
// ---- chicken: every part that sticks out starts with a 45 degree slope
module out(x0, x1, y0, y1, z0, z1) translate([x1, 0, 0]) rotate([90, 0, -90]) linear_extrude(x1 - x0)      // front bottom edge sloped; y1 = where it grows out
  polygon([[-y1, z0], [-y0, z0 + y1 - y0], [-y0, z1], [-y1, z1]]);
hen_leg = 4;                      // height of the legs
module chicken() difference() {
  union() {
    both() { b(2, 5.7, 8.5, 12.5, 0, hen_leg + eps); b(1.6, 6.1, 4.5, 12.5, 0, 1.2); }                       // legs and feet
    translate([-5.8, 0, 0]) rotate([90, 0, 90]) linear_extrude(11.6)                                         // body, neck and tail from the side
      polygon([[8.5, hen_leg], [12.5, hen_leg], [17, 8.5], [17, 14.4], [5, 14.4], [5, 7.5]]);
    translate([-3, 0, 0]) rotate([90, 0, 90]) linear_extrude(6) polygon([[16.5, 9.5], [19.2, 12.2], [19.2, 16.6], [16.5, 16.6]]);
    translate([-3.8, 0, 0]) rotate([90, 0, 90]) linear_extrude(7.6) polygon([[5.5, 8], [5, 8], [1, 12], [1, 19.6], [7.4, 19.6], [7.4, 14], [5.5, 14]]);
    both() translate([0, 15.4, 0]) rotate([90, 0, 0]) linear_extrude(9) polygon([[5.7, 6.6], [7.4, 8.3], [7.4, 13.4], [5.7, 13.4]]);        // wings
    out(-1, 1, 0.2, 1 + eps, 11.8, hen_beak[0] + eps);       // wattle
    out(-2, 2, -0.8, 1 + eps, hen_beak[0], hen_beak[1]);     // beak
  }
  both() for (x = [2.9, 4.5]) b(x, x + 0.5, 3, 6, -1, 2);    // toes
  both() for (y = [8.6, 10.8, 13]) b(7, 9, y, y + 0.6, 5, 11.2);             // feathers, carved in
  both() for (y = [9.7, 11.9]) b(7, 9, y, y + 0.6, 11.4, 20);
  for (x = [-1.4, 0.8]) b(x, x + 0.6, 18.7, 20, 11, 20);
  for (p = [[-3.6, 9], [2.4, 9], [-0.6, 11], [-3.6, 13], [2.4, 13]]) b(p[0], p[0] + 1.2, p[1], p[1] + 1.4, 13.8, 20);
}
hen_beak = [13.6, 15.6]; hen_eye = [16.2, 17.2];
module shape() { if (animal == "frog") frog(); else if (animal == "lizard") lizard(); else chicken(); }
module zone(k) {
  if (animal == "frog" && k == 2) b(-20, 20, -5, 30, frog_eye[0], frog_eye[1]);
  if (animal == "lizard" && k == 2) b(-20, 20, -5, 30, lizard_top + 0.002, 20);
  if (animal == "chicken") {
    if (k == 2) { b(-20, 20, -5, 30, -1, hen_leg - 0.002); b(-2.1, 2.1, -3, 0.999, hen_beak[0], hen_beak[1] + 0.001); }
    if (k == 3) b(-1.1, 1.1, -3, 0.998, 10, hen_beak[0]);
    if (k == 4) both() b(2.6, 5, 0, 2.2, hen_eye[0], hen_eye[1]);
  }
}
nk = animal == "chicken" ? 4 : 2;
module body(k) scale(size) { if (k == 1) difference() { shape(); for (j = [2:nk]) zone(j); } else intersection() { shape(); zone(k); } }
if (part == "assembled") for (k = [1:nk]) color(colors[k - 1]) render() body(k);
for (k = [1:nk]) if (part == str("color_", k)) body(k);
