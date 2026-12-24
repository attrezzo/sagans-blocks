// Sagan's Blocks: SETTINGS FOR THE WHOLE SET.
//
// Cube size and walls, snap fit, magnet size and pockets, connector size and fit, print settings and shared colors.
// Change a number here and every file follows:
//
//   settings.scad            <- this file
//     patterns.scad          <- the 35 block patterns; it includes block-looks.scad, where you change how a block looks
//       base-cube.scad       <- the base cube (includes both)
//         grid.scad, battery-case.scad (which also includes switch-parts.scad), scenery.scad
//   cargo-tub.scad takes the cube size from settings.scad; track-ramp.scad stands on its own.
//
// Keep all the files in one folder. This file draws nothing by itself. The Customizer only lists the settings of the
// file you have open, so edit the numbers below in the editor and save.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Magnets] */
// MAGNET SIZE. Widest dimension of your magnet (mm): the diameter of a disc or cylinder, the side of a cube, the longest side of a bar. Every block in the library follows these two numbers.
magnet_diameter = 3; // [1:0.5:5]
// Second dimension of your magnet (mm): the thickness of a disc, the length of a short cylinder, the side of a cube.
magnet_thickness = 2; // [1:0.5:5]
// Room added so the magnet can turn in its chamber (mm). Chamber = diagonal of the magnet + this, rounded to 0.1. A 3 x 2 magnet gets 4.4, a 3 x 3 x 3 cube gets 5.0.
magnet_play = 0.8; // [0.4:0.1:1.5]
// Set the chamber size by hand instead (mm). 0 = work it out from the magnet size.
magnet_pocket_manual = 0; // [0:0.1:7]
// Thinnest wall allowed between a chamber and the outside (mm)
magnet_wall = 0.6;
// "keep" = texture stays over the chambers and magnet_wall is measured from the deepest texture, so the magnet sits up to 0.35 mm further in. "flat" = no texture over the chambers, magnet as close as magnet_wall.
magnet_texture = "keep"; // [keep, flat]
// Thickness of the chamber walls that stand inside the box (mm)
magnet_cup_wall = 0.8;
// Thickness of the glued cap (mm)
magnet_cap_thickness = 1.8;
// Gap between a cap and the box walls and rim it sits against (mm)
magnet_cap_clearance = 0.1;
// Height of the rim that stands around each cap, so the cap drops into a socket and cannot slide while the glue sets (mm). 0 = no rim.
magnet_cap_rim = 1.0;
// Size of the small rest in the far corner of each top chamber (mm). With the two chamber walls it holds the cap on three sides, so the cap cannot tip into the chamber. 0 = none. It is made smaller by itself when the magnet would not drop in past it.
magnet_cap_rest = 1.0;
// (worked out) inside size of each chamber
magnet_pocket = magnet_pocket_manual > 0 ? magnet_pocket_manual
  : round((sqrt(magnet_diameter*magnet_diameter + magnet_thickness*magnet_thickness) + magnet_play) * 10) / 10;


/* [Magnet pocket locations] */
// Use the four corners at the block top. Each is an open cup inside the box: drop the magnet in, then glue a printed cap (part = magnet_cap) on top.
magnet_top_corners = true;
// Use the four corners at the lid. Each chamber is open toward the lid, and the lid closes it. Glue the lid on.
magnet_bottom_corners = true;

/* [Cube] */
// Outside size of the cube (mm)
cube_size = 20;
// Side wall thickness (mm)
wall = 2.2;
// Top thickness (mm). The top is the first layers of the print.
top_thickness = 2.2;
// Lid plate thickness (mm)
lid_thickness = 2.2;
// Width of the shell skin that wraps around the lid edge, so the seam sits on the bottom face only (mm)
lid_skin = 1.2;
// Gap between lid edge and shell, per side (mm)
lid_clearance = 0.2;

/* [Snap fit] */
// The lid carries a short hollow plug. A bead runs along all four sides of the plug and clicks into a groove around the inside of the walls.
// Plug height above the lid plate (mm)
plug_height = 3.5;
// Plug wall thickness (mm). Thinner flexes more easily.
plug_wall = 1.0;
// Gap between plug and inside wall, per side (mm)
plug_clearance = 0.15;
// How far the bead sticks out past the plug (mm). The plug wall flexes in by this minus plug_clearance.
bead_depth = 0.4;
// Shave this much off the tip of the lid's bead to loosen the snap (mm). Only the lid changes; the groove in the box and the flush seat stay the same. First test print was a little tight at 0, so 0.05.
bead_trim = 0.05;
// Bead center height above the lid plate (mm)
bead_z = 2.0;
// Flat top of the bead (mm)
bead_land = 0.4;
// Lead-in angle of the bead top, from vertical (degrees)
bead_lead_angle = 45;
// Angle of the holding faces on the bead and in the groove, from vertical (degrees). Both are overhangs when printed, so 45 prints cleanly without supports. 60 holds harder but is a steeper overhang.
bead_retention_angle = 45; // [45:5:90]
// Up-and-down play between the bead and the groove when the lid is fully seated (mm). 0 = the snap holds the lid flush with the bottom of the cube.
snap_seat_gap = 0;
// Bead stops this far short of each plug corner, so the plug walls can bow (mm)
bead_corner_inset = 2.0;
// Extra room in the groove around the bead (mm)
groove_clearance = 0.1;
// Clearance cut around the back of any connector that reaches the plug (mm)
plug_notch_clearance = 0.3;
// Cut small pry notches in the lid edges and the block rim so a flat screwdriver can open the lid. Off: the blocks are assembled once and glued.
pry_notch = false;
// Universal lid: notch the plug for male AND female connectors on all four sides, and put any pry notches on all four lid edges, so any lid fits any box in any rotation. Off = notch only for this box's own connectors.
universal_lid = true;

/* [Connectors] */
// Diagonal angle from horizontal (degrees). 45 = corner to corner.
conn_angle = 45; // [0:5:90]
// Height of the east/west hole centers above the bottom (mm). Must match on every block.
ew_center_z = 10;
// Height of the north/south hole centers (mm)
ns_center_z = 10;

// Connector length (mm)
conn_length = 15;
// Connector height (mm)
conn_height = 4;
// Radius of the rounded ends (mm)
conn_end_radius = 2.0;
// Total connector depth (mm). Only used to check that connectors don't hit each other inside the cube; the back sticks into the cavity.
conn_depth = 3;
// Hole clearance per side at the OUTSIDE face (mm). 0 = exactly 15 x 4. 0.1 was a tight push fit in the test prints; 0.15 with the taper below was right. 0.2 is loose.
conn_clearance = 0.15;
// Extra clearance per side at the INSIDE face (mm). The hole opens up toward the inside of the box, so a connector pushed in from inside finds its own way. 0 = straight hole.
conn_taper = 0.15;
// Extra clearance per side for the two holes whose outside face prints on the bed: the block top (side 1) and the lid (mm). The first layer gets squashed wider on the bed, which can make these two holes come out tighter than the side holes. 0 = same as the side holes.
conn_bed_extra = 0;
// Room around the square lip of the lid's own connector (mm per side). The lid's clip walls are cut back this far from the lip, so the connector seats flush on the inside of the lid.
lid_lip_relief = 0.5;

/* [Printing] */
// First layer height in your slicer (mm). Texture on the two faces that print against the bed (block top, lid bottom) is cut in whole layers, so it prints exactly as drawn.
first_layer_height = 0.2;
// Layer height in your slicer (mm)
layer_height = 0.2;
// Deepest texture allowed on the two bed faces (mm). At 0.2 mm layers, 0.35 gives one depth there (0.2 mm). Two depths need this at 0.4, or a layer height of 0.15 or finer.
bed_texture_limit = 0.35;
// Raised rim kept around the edge of the two bed faces and around their connector holes (mm). Texture there would leave the walls above it hanging in the air.
bed_rim = 0.7;

/* [Seams of multi-cube blocks] */
// Width and depth of the groove between the cubes of a multi-cube block (mm)
seam_w = 1.0;
seam_d = 0.8;

/* [Texture and colors] */
// Deep texture recess on the side faces (mm). Keep at or under 0.35.
texture_deep = 0.35;
// Shallow texture recess on the side faces (mm)
texture_shallow = 0.18;
// "color" = each block in its own filaments. "carved" = every block in ONE filament, its pattern carved in as grooves (no filament changes).
color_detail = "color"; // [color, carved]
// How deep the pattern colors go into the top face (mm). Every 0.2 mm is one layer that needs more than one filament. Raise it if the color below shines through; 0 = all the way through the top.
top_color_depth = 0.4; // [0:0.2:2.2]
// Signal yellow: the yellow track, the power cell and the lamp core. A translucent filament can glow from inside.
color_signal = "#ffd21f";
// Red of the red dust trail. A translucent red can glow from inside.
color_trail = "#b3170c";
// Snow of snow_top. A block that already has this color prints the snow in the same filament.
color_snow = "#f4f4f0";
// Switch housing plate and battery slider
color_housing = "#2b3440";
// Switch handle and lamp post
color_handle = "#ff7759";
