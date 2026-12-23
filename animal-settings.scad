// Sagan's Blocks: Animal settings: sizes shared by animals.scad (pig, sheep, cat, cow) and horse.scad (horse, and the legs of horse and cow).
// This file draws nothing by itself. Magnet and block sizes are in settings.scad.
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// Width and height of a leg (mm). Horse and cow use the same leg.
leg_w = 7.5; // [7.5:0.25:9]
leg_h = 20; // [15:0.5:40]
// How far the cow's legs sit inside its body (mm). The horse stands on top of its legs.
leg_recess = 5; // [3:0.5:6]
// Room around a leg in the cow's cutouts, per side (mm)
recess_fit = 0.15; // [0.1:0.05:0.4]
// Height of one step of the carved relief (mm)
relief_step = 0.35; // [0.15:0.05:0.35]
