// Sagan's Blocks: The BASE CUBE. Hollow 20 mm snap-lid cube with magnetic 3-pin connector slots, optional loose-magnet
// chambers in the free corners, 35 patterns with full-thickness color, and an optional red dust trail on top.
//
// Every block file in this folder starts with
//   include <base-cube.scad>
// and builds on the modules here, so a change in this file changes all of them. Keep them in one folder.
//
// Frame used throughout (the "block frame"):
//   The cube sits on its lid. X = east/west, Y = north/south, Z = up.
//   Cube spans x,y in [-S/2, S/2] and z in [0, S]. The lid is the bottom face.
//
// Printing: the shell prints upside down (the top face is the first layer),
// the lid prints flat with its outside face on the bed. Use part = "plate"
// (or the per-part exports in export.sh) to get both in print orientation.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md). Written from scratch; no code copied from other libraries.

// Sizes that run through the whole set (cube size, walls, snap fit, magnet size and pockets, connector size,
// print settings, colours) are in settings.scad. Change them there and every block follows.
include <settings.scad>
// The block patterns and their colors
include <patterns.scad>

/* [Part to render] */
// What to render. "assembled" previews the closed block in color. "plate" lays both parts out for printing. "shell_color_N" exports one filament's body of the shell; "lid" exports the lid (one color, print it separately).
part = "assembled"; // [assembled, exploded, plate, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, top_lid, top_lid_color_1, top_lid_color_2, top_lid_color_3, top_lid_color_4, magnet_cap, section, magnet_section]
// Put exported parts in print orientation (shell flipped). Keep this on so all bodies line up in the slicer.
print_orientation = true;
// TWO LIDS: the box becomes a four-wall sleeve with a snap lid at the bottom AND at the top (part = top_lid). The top corner magnets then sit in chambers that the top lid closes, so there are no caps to glue. Off = the normal box with a closed top.
two_lids = false;
// Two lids only: a post in the middle of the top lid that reaches down to just above the bottom lid, so a foot on the block is carried straight to the floor instead of by the lid's seat. Left out by itself when the top or the lid has a connector (it would be in the way).
top_lid_post = true;
// Width of the post's cross arms (mm)
top_post_width = 8; // [3:0.5:9]
// Thickness of the post's cross arms (mm)
top_post_wall = 2.4; // [0.8:0.2:3]
// Gap between the post and the bottom lid (mm)
top_post_gap = 0.15; // [0.1:0.05:1]

/* [Corner magnets] */
// Build a chamber for a loose magnet in every corner that is clear of the connector holes. The magnet is not glued: it rolls around in its chamber and turns to grab the magnet in the neighboring block. Off = the plain block.
corner_magnets = true;
// (magnet size, chamber and cap settings: see settings.scad)

/* [Magnetic connectors] */
// Each face gets no hole, a male hole or a female hole. Seen from outside that face:
//   male   = diagonal top left to bottom right  "\"
//   female = diagonal top right to bottom left  "/"
// A male face always lines up with a female face on the neighbor, because touching faces are mirror images.
// Side numbers: 1 is the block's top (printed face down on the bed); 2 to 5 go clockwise around the sides seen from above.
// Side 1: block top. A hole here cuts the middle out of a red dust trail (about 25 of 59 mm2 of red is lost), so it is off by default.
side_1_top = "none"; // [none, male, female]
// Side 2: north (+Y)
side_2_north = "male"; // [none, male, female]
// Side 3: east (+X)
side_3_east = "male"; // [none, male, female]
// Side 4: south (-Y)
side_4_south = "female"; // [none, male, female]
// Side 5: west (-X)
side_5_west = "female"; // [none, male, female]
// Lid (block bottom), seen from below
lid_connector = "none"; // [none, male, female]
/* [Block type and colors] */
// Which block to make. Each uses at most 4 filaments, one per main color; shading comes from texture, not extra colors.
block = "shoreline"; // [shoreline, cobblestone, power_cell, plasma_pool, rift_stone, chevron_stone, seed_stone, lantern_tile, fern_cap, scallop_cap, driftwood, facet_rock, ice_ledge, strata, star_glass, button_cap, boards, grassy_dirt, gray_cobblestone, dirt, molten_rock, ember_crust, cinder_rock, amber_ore, glow_crystal, moss_cinder, lichen_cinder, log, shard_ore, snowcap, sandstone, night_glass, mushroom, planks, red_dust_block]
// Snow on top of the block, reaching down the sides. Works with every block.
snow_top = false;
// Lower edge of the snow: "arched" = deeper at the corners (two rows of squares mix colors), "flat" = straight (no mixed layers)
snow_edge = "arched"; // [arched, flat]
// Shallow surface texture on the outside faces
texture_on = true;
/* [Red dust trail] */
// Red dust trail on the top (side 1): a blob in the center and a poured-looking trail out to the sides you pick. Works with every block.
red_dust_trail = false;
// "red_dust" = the red dust trail. "yellow_track" = a square pad with straight yellow tracks in its place.
trail_look = "red_dust"; // [red_dust, yellow_track]
// Trail from the center to side 2 (north)
trail_to_side_2 = true;
// Trail from the center to side 3 (east)
trail_to_side_3 = false;
// Trail from the center to side 4 (south)
trail_to_side_4 = true;
// Trail from the center to side 5 (west)
trail_to_side_5 = false;
// How deep the trail color goes into the top (mm). 0 = the full top thickness, so a translucent filament can glow from inside.
trail_depth = 0;
// Yellow track only: size of the center pad (mm)
trail_pad = 6;
// Yellow track only: size of the square opening in the pad, which shows the block color (mm). 0 = solid pad.
trail_pad_hole = 2;
// Trail width (mm)
trail_width = 2.0;
// Yellow track only: sideways step in each track (mm). The track always meets the edge in the middle. 0 = straight.
trail_jog = 2.0; // [0:0.5:3.5]
// The trail only shows on the top face: within this distance of the cube's edge it is one layer deep (mm)
trail_edge_skin = 0.8;
// The trail is flat against the build plate: no block texture inside it or within this distance around it (mm)
trail_flat_margin = 0.3;
// How thick the trail color stays under the trail (mm). The inside of the top is hollowed out over the trail down to this, so light gets through. 0 = no hollow, full thickness.
trail_skin = 0.6; // [0:0.2:2.2]
// Ribs across the hollow, like slicer infill, to keep the top strong: rib width (mm)
trail_rib = 0.8; // [0:0.05:1.2]
// true = only the skin is in the trail color, and the ribs and rim behind it are in the color of the top: fewer filament changes, but less light
trail_red_skin_only = false;
// Distance between ribs (mm)
trail_rib_gap = 3.0; // [1:0.2:6]
// Wall in the trail color left around the hollow, inside the trail outline (mm). 0.45 is one printed line and holds the edge of the thin skin. The slicer drops anything thinner than about 0.4; 0.05 gives the most light, but then only the ribs hold the skin.
trail_rim = 0.45; // [0.05:0.05:0.8]
// Red dust only: radius of the blob in the center (mm)
trail_blob_radius = 2.6;
// Red dust only: how far the trail wanders side to side (mm). It always meets the edge in the middle.
trail_wander = 1.2; // [0:0.1:3]
// Red dust only: loose specks beside each trail (0 = none)
trail_specks = 3; // [0:6]
// Red dust only: change this to get a different messy trail
trail_seed = 4;

/* [Hidden] */
// true when this file is opened by itself. Files that include it set this to false, so only their own part is drawn.
cube_standalone = true;
$fn = 48;
eps = 0.01;
S = cube_size;
ci = S - 2*wall;                       // cavity width
lid_w = S - 2*lid_skin - 2*lid_clearance;
cw = conn_length + 2*conn_clearance;   // slot length
ch = conn_height + 2*conn_clearance;   // slot height
cr = min(conn_end_radius + conn_clearance, ch/2);

// ---------------------------------------------------------------------------
// Vector helpers
// ---------------------------------------------------------------------------
function cross3(a, b) = [a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0]];
function frame_matrix(a, b, n, p) =
  [[a[0], b[0], n[0], p[0]],
   [a[1], b[1], n[1], p[1]],
   [a[2], b[2], n[2], p[2]],
   [0, 0, 0, 1]];
function xform(a, b, n, p, q) = p + a*q[0] + b*q[1] + n*q[2];
function vmin(l) = [min([for (v=l) v[0]]), min([for (v=l) v[1]]), min([for (v=l) v[2]])];
function vmax(l) = [max([for (v=l) v[0]]), max([for (v=l) v[1]]), max([for (v=l) v[2]])];
// World AABB of a local box [lo, hi] mapped through a face frame
function frame_box(a, b, n, p, lo, hi) =
  let(c = [for (x=[lo[0],hi[0]], y=[lo[1],hi[1]], z=[lo[2],hi[2]]) xform(a, b, n, p, [x,y,z])])
  [vmin(c), vmax(c)];

module world_box(bx) translate(bx[0]) cube(bx[1] - bx[0]);

// ---------------------------------------------------------------------------
// Connector faces. Each entry: [name, enabled, origin on outer face, long axis a, inward normal n]
// ---------------------------------------------------------------------------
// Long axis of the connector on a face: angle t from the face's "right" direction r, tilting down (away from "up" u), as seen from outside.
function long_axis(r, u, t) = r*cos(t) - u*sin(t);
// right/up seen from outside each face; male tilts down to the right, female up to the right
function gender_tilt(g) = g == "female" ? -conn_angle : conn_angle;
function on(g) = g == "male" || g == "female";
ax_east  = long_axis([0,1,0],  [0,0,1], gender_tilt(side_3_east));
ax_west  = long_axis([0,-1,0], [0,0,1], gender_tilt(side_5_west));
ax_north = long_axis([-1,0,0], [0,0,1], gender_tilt(side_2_north));
ax_south = long_axis([1,0,0],  [0,0,1], gender_tilt(side_4_south));
ax_top   = long_axis([1,0,0],  [0,1,0], gender_tilt(side_1_top));
ax_bot   = long_axis([-1,0,0], [0,1,0], gender_tilt(lid_connector));

conn_faces = [
  ["east",   on(side_3_east), [ S/2, 0, ew_center_z], ax_east, [-1,0,0]],
  ["west",   on(side_5_west), [-S/2, 0, ew_center_z], ax_west, [ 1,0,0]],
  ["north",  on(side_2_north), [0,  S/2, ns_center_z], ax_north, [0,-1,0]],
  ["south",  on(side_4_south), [0, -S/2, ns_center_z], ax_south, [0, 1,0]],
  ["top",    on(side_1_top), [0, 0, S],              ax_top,  [0,0,-1]],
  ["bottom", on(lid_connector), [0, 0, 0],              ax_bot,  [0,0, 1]]
];

function face_frame(f) = let(a = f[3], n = f[4], b = cross3(n, a)) [a, b, n, f[2]];

// Wall, top or lid thickness at this face
function face_wall(name) = name == "top" ? top_thickness : name == "bottom" ? lid_thickness : wall;

module stadium2d(l, h, r) {
  hull() for (s = [-1, 1]) translate([s*(l/2 - r), 0]) circle(r = r);
}

// Through-hole, in local frame (outer face at z=0, inward +z)
module slot2d(c) stadium2d(conn_length + 2*c, conn_height + 2*c, min(conn_end_radius + c, conn_height/2 + c));
function face_extra(name) = name == "top" || name == "bottom" ? max(0, conn_bed_extra) : 0;
module conn_slot_local(wt, extra = 0) {
  // conn_clearance at the outside face (z = 0), widening in a straight line to conn_clearance + conn_taper at the inside face (z = wt)
  hull() {
    translate([0, 0, -1]) linear_extrude(1) slot2d(conn_clearance + extra);
    translate([0, 0, wt]) linear_extrude(1) slot2d(conn_clearance + extra + max(0, conn_taper));
  }
}

module at_face(f) {
  fr = face_frame(f);
  multmatrix(frame_matrix(fr[0], fr[1], fr[2], fr[3])) children();
}

module conn_slots() {
  for (f = conn_faces) if (f[1]) at_face(f) conn_slot_local(face_wall(f[0]), face_extra(f[0]));
}
// Connector body envelope (for clearing the plug), in local frame
module conn_body_local(c) {
  translate([-conn_length/2 - c, -conn_height/2 - c, -1]) cube([conn_length + 2*c, conn_height + 2*c, conn_depth + 1 + c]);
}
module conn_side_bodies(c) {
  for (f = conn_faces) if (f[1] && f[0] != "bottom" && f[0] != "top") at_face(f) notch_body_local(c);
}
// Every side connector any box could have: both slants, both side heights, all four walls
module conn_all_possible_bodies(c) {
  for (r = [0, 90, 180, 270], t = [conn_angle, -conn_angle], zc = [ew_center_z, ns_center_z]) rotate([0, 0, r]) {
    a = long_axis([-1,0,0], [0,0,1], t); n = [0,-1,0];
    multmatrix(frame_matrix(a, cross3(n, a), n, [0, S/2, zc])) notch_body_local(c);
  }
}
// Same outline as the connector body, but deep enough to cut clean through the plug wall
module notch_body_local(c) {
  d = S/2 - (plug_o - plug_wall) + 0.5;
  translate([-conn_length/2 - c, -conn_height/2 - c, -1]) cube([conn_length + 2*c, conn_height + 2*c, d + 1]);
}

// ---------------------------------------------------------------------------
// Snap ring: hollow plug on the lid with a bead on all four sides,
// clicking into a groove around the inside of the walls.
// Profiles are drawn for the north (+Y) wall and rotated onto the others.
// ---------------------------------------------------------------------------
plug_o = ci/2 - plug_clearance;                 // plug outer face, distance from center
bead_lead_h = bead_depth / tan(bead_lead_angle);
bead_ret_h  = bead_retention_angle >= 89.9 ? 0 : bead_depth / tan(bead_retention_angle);
bead_lo = lid_thickness + bead_z - bead_land/2;  // bottom of the flat land
bead_hi = lid_thickness + bead_z + bead_land/2;  // top of the flat land
bead_len = 2*plug_o - 2*bead_corner_inset;

// t trims the tip: the sloped faces stay on the same planes, the bead just ends t sooner
module bead_profile(y0, d, lo, hi, ret_h, lead_h, t = 0) {
  polygon([[y0 - eps, lo - ret_h], [y0 + d - t, lo - t * ret_h / d], [y0 + d - t, hi + t * lead_h / d], [y0 - eps, hi + lead_h]]);
}
module plug() {
  difference() {
    translate([-plug_o, -plug_o, lid_thickness - eps]) cube([2*plug_o, 2*plug_o, plug_height + eps]);
    translate([-plug_o + plug_wall, -plug_o + plug_wall, lid_thickness]) cube([2*(plug_o - plug_wall), 2*(plug_o - plug_wall), plug_height + 1]);
  }
  for (r = [0, 90, 180, 270]) rotate([0, 0, r])
    translate([-bead_len/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(bead_len)
      bead_profile(plug_o, bead_depth, bead_lo, bead_hi, bead_ret_h, bead_lead_h, bead_trim);
}
groove_d = bead_depth - plug_clearance + groove_clearance;
// Holding face of the groove: the same plane as the bead's holding face when the lid is seated,
// so the lid cannot hang below the cube. It is the only overhang in the groove when the shell
// prints upside down, and it slopes at bead_retention_angle (45 degrees by default).
k_hold = bead_retention_angle >= 89.9 ? 0 : 1 / tan(bead_retention_angle);
function hold_z(y) = bead_lo - bead_ret_h + (y - plug_o) * k_hold - snap_seat_gap;
module snap_grooves() {
  // continuous groove around the cavity
  for (r = [0, 90, 180, 270]) rotate([0, 0, r])
    translate([-ci/2 - groove_d, 0, 0]) rotate([90, 0, 90]) linear_extrude(ci + 2*groove_d)
      polygon([
        [ci/2 - eps,          hold_z(ci/2 - eps)],
        [ci/2 + groove_d,     hold_z(ci/2 + groove_d)],
        [ci/2 + groove_d,     bead_hi + groove_clearance],
        [ci/2 - eps,          bead_hi + groove_clearance + groove_d]   // this side opens up as the shell prints, so it is not an overhang
      ]);
}

// ---------------------------------------------------------------------------
// Corner magnets. A chamber sits behind the three outer faces of each free corner.
// Everything is drawn for the +X +Y corner and mirrored onto the others.
//   Top corners:    an open cup standing on the inside of the top. It prints open side up.
//                   The magnet drops in and a flat printed cap is glued on.
//   Bottom corners: a chamber that grows out of the two walls on a 45 degree slope,
//                   open toward the lid. The lid (thinned in its corners) closes it.
// A corner is skipped when a connector hole on one of its three faces ends near it.
// ---------------------------------------------------------------------------
mag_tex_keep = magnet_texture == "keep" && texture_on;
mag_off_side = magnet_wall + (mag_tex_keep ? max(texture_deep, texture_shallow) : 0);   // chamber to side face
mag_bed_tex  = first_layer_height + layer_height <= bed_texture_limit + 0.001 ? first_layer_height + layer_height : min(first_layer_height, bed_texture_limit);
mag_off_bed  = magnet_wall + (mag_tex_keep ? mag_bed_tex : 0);                            // chamber to top or bottom face
mag_xo = S/2 - mag_off_side;                   // chamber outer face
mag_xi = mag_xo - magnet_pocket;               // chamber inner face
mag_xa = mag_xi - magnet_cup_wall;             // outside of the walls standing in the box
mag_zt = S - mag_off_bed;                      // top chamber: face nearest the block top
mag_zc = mag_zt - magnet_pocket;               // top chamber: open end, where the cap sits
mag_tt = max(0, mag_xo - ci/2);                // how far the chamber reaches into the side walls
mag_zb = mag_off_bed;                          // bottom chamber: face nearest the block bottom (inside the lid)
mag_ze = mag_zb + magnet_pocket;               // bottom chamber: closed end
mag_zf = mag_ze + magnet_cup_wall;             // far side of its end wall
mag_w  = ci/2 - mag_xa;                        // size of the 45 degree support under a bottom chamber
mag_tb = max(0, mag_xo - (S/2 - lid_skin));    // how far the chamber reaches into the skin around the lid
mag_cap_w = ci/2 - magnet_cap_clearance - mag_xa;
mag_rim_x = mag_xa - magnet_cap_clearance - magnet_cup_wall;   // outside of the rim around a cap
// The cap rest may only be so big that the magnet (edge on) still drops past it with 0.3 to spare
mag_rest_max = 2 * (magnet_pocket - mag_tt) - (magnet_diameter + magnet_thickness) - 0.3;
mag_rest = mag_rest_max >= magnet_cap_rest - 0.001 ? magnet_cap_rest : max(0, mag_rest_max);
// Connector on a side wall beside a bottom chamber: the 45 degree support is cut back along the edge of the
// connector's square lip (which is itself at 45 degrees, so the cut still prints without support).
mag_lip_k = sqrt(2) * (conn_height/2 + 0.3);
function mag_side_conn(n) = [for (f = conn_faces) if (f[1] && f[4] == n) f[2][2]];   // center heights of connectors on the face with normal n
module mag_corbel_trim(c, flip = false) {     // flip: used upside down under a top lid
  top = mag_zf + mag_w;
  for (z0 = mag_side_conn([c[0], 0, 0])) let(zc = flip ? S - z0 : z0) if (top > mag_xa - mag_lip_k + zc)      // connector on the X wall: keep y - (z - zc) >= k
    translate([0, mag_lip_k, zc]) rotate([45, 0, 0]) translate([-S, -2*S, 0]) cube([3*S, 2*S, 2*S]);
  for (z0 = mag_side_conn([0, c[1], 0])) let(zc = flip ? S - z0 : z0) if (top > mag_xa - mag_lip_k + zc)      // connector on the Y wall
    translate([mag_lip_k, 0, zc]) rotate([0, -45, 0]) translate([-2*S, -S, 0]) cube([2*S, 3*S, 2*S]);
}

mag_corners = [for (sz = [1, -1], sy = [1, -1], sx = [1, -1]) [sx, sy, sz]];
function mag_name(c) = str(c[2] > 0 ? "top " : "bottom ", c[1] > 0 ? "north" : "south", c[0] > 0 ? "-east" : "-west");
// Space the chamber needs on each face, measured from the face center toward the corner
function mag_keep(c, j) = j < 2 ? mag_xa - magnet_cap_clearance - magnet_cup_wall - 0.3 : c[2] > 0 ? mag_zc - magnet_cap_thickness - S/2 : S/2 - (mag_zf + mag_w/2);
// Distance from a connector's body (seen face on) to the space a corner chamber needs
function mag_slot_dist(f, c) = min([for (i = [0:20]) let(t = (i/20 - 0.5) * conn_length, p = f[2] + f[3]*t - [0, 0, S/2])
  norm([for (j = [0:2]) f[4][j] != 0 ? 0 : max(mag_keep(c, j) - p[j]*c[j], 0)])]);
function mag_blocked_by(f, c) = f[1] && f[4]*c < 0 && mag_slot_dist(f, c) < conn_height/2 + plug_notch_clearance + 0.3;
function mag_blocked(c) = len([for (f = conn_faces) if (mag_blocked_by(f, c)) 1]) > 0;
function mag_wanted(c) = corner_magnets && (c[2] > 0 ? magnet_top_corners : magnet_bottom_corners);
// Two lids: a top corner is built like a bottom corner, upside down. It is checked as a bottom corner of the mirrored block.
function mag_mz(f) = [f[0], f[1], [f[2][0], f[2][1], S - f[2][2]], [f[3][0], f[3][1], -f[3][2]], [f[4][0], f[4][1], -f[4][2]]];
function mag_blocked2(c) = len([for (f = conn_faces) if (mag_blocked_by(mag_mz(f), [c[0], c[1], -1])) 1]) > 0;
function mag_is_blocked(c) = two_lids && c[2] > 0 ? mag_blocked2(c) : mag_blocked(c);
mag_active = [for (c = mag_corners) if (mag_wanted(c) && !mag_is_blocked(c)) c];
mag_top_all = [for (c = mag_active) if (c[2] > 0) c];
mag_top  = two_lids ? [] : mag_top_all;     // top corners built as cups with glued caps (one lid)
mag_top2 = two_lids ? mag_top_all : [];     // top corners closed by the top lid (two lids)
mag_bot = [for (c = mag_active) if (c[2] < 0) c];
// Lid: a universal lid gets a pocket in every corner its own connector leaves free, and loses all four plug corners
mag_lid_pockets = !(corner_magnets && magnet_bottom_corners) ? [] :
  universal_lid ? [for (c = mag_corners) if (c[2] < 0 && !mag_blocked_by(conn_faces[5], c)) c] : mag_bot;
mag_lid_plug_cuts = !(corner_magnets && magnet_bottom_corners) ? [] :
  universal_lid ? [for (c = mag_corners) if (c[2] < 0) c] : mag_bot;

module mag_at(c) mirror([c[0] < 0 ? 1 : 0, 0, 0]) mirror([0, c[1] < 0 ? 1 : 0, 0]) children();
module mag_sq(x0, x1, z, h = eps) translate([x0, x0, z]) cube([x1 - x0, x1 - x0, h]);

// Added to the shell
// (the corner lists are arguments so that multi-cube files can reuse these modules cube by cube)
module mag_shell_add(top = mag_top, bot = mag_bot) {
  for (c = top) mag_at(c) {
    mag_sq(mag_xa, ci/2 + eps, mag_zc, S - top_thickness - mag_zc + eps);
    // rim around the cap on the two sides that face into the box (the box walls hold the other two sides)
    if (magnet_cap_rim > 0) difference() {
      mag_sq(mag_rim_x, ci/2 + eps, mag_zc - magnet_cap_rim, S - top_thickness - mag_zc + magnet_cap_rim + eps);
      mag_sq(mag_xa - magnet_cap_clearance, S, mag_zc - magnet_cap_rim - 1, magnet_cap_rim + 1);
    }
  }
  for (c = bot) mag_at(c) {
    // walls and end wall of the chamber (0.1 short of the lid so the lid still seats on the box)
    mag_sq(mag_xa, ci/2 + groove_d + 0.2, lid_thickness + 0.1, mag_zf - lid_thickness - 0.1);
    // 45 degree supports growing out of the two walls
    difference() {
      union() {
        hull() { mag_sq(mag_xa, ci/2 + eps, mag_zf - eps); translate([mag_xa, ci/2, mag_zf + mag_w - eps]) cube([mag_w + eps, eps, eps]); }
        hull() { mag_sq(mag_xa, ci/2 + eps, mag_zf - eps); translate([ci/2, mag_xa, mag_zf + mag_w - eps]) cube([eps, mag_w + eps, eps]); }
      }
      mag_corbel_trim(c);
    }
  }
}
// Cut from the shell
module mag_shell_cut(top = mag_top, bot = mag_bot) {
  for (c = top) mag_at(c) difference() {
    union() {
      mag_sq(mag_xi, mag_xo, mag_zc, mag_zt - mag_zc);
      // where the chamber reaches into the side walls, the wall closes back in at 45 degrees (no support needed)
      if (mag_tt > 0) hull() { mag_sq(mag_xi, mag_xo, mag_zc); mag_sq(mag_xi, ci/2, mag_zc - mag_tt - eps); }
    }
    mag_cap_rest();
  }
  for (c = bot) mag_at(c) {
    mag_sq(mag_xi, mag_xo, lid_thickness, mag_ze - lid_thickness);
    if (mag_tb > 0) hull() { mag_sq(mag_xi, mag_xo, lid_thickness); mag_sq(mag_xi, S/2 - lid_skin, lid_thickness - mag_tb - eps); }
  }
}
// Rest for the cap in the far corner of a top chamber: flat at the cap, and sloping back into the
// chamber corner at 45 degrees underneath, so it prints without support.
module mag_cap_rest() {
  if (mag_rest > 0) {
    s0 = 2 * (ci/2) - mag_rest;       // the rest's edge at the cap: x + y = s0
    e = mag_xo + 0.3;                        // a little way into the walls
    hull() for (pt = [[e, s0 - e, mag_zc], [s0 - e, e, mag_zc], [e, e, mag_zc], [e, e, mag_zc + (2*e - s0) / sqrt(2)]])
      translate(pt) cube(eps, center = true);
  }
}
// Cut from the lid
module mag_lid_cut(pk = mag_lid_pockets, pc = mag_lid_plug_cuts) {
  for (c = pk) mag_at(c) mag_sq(mag_xi, S, mag_zb, lid_thickness - mag_zb + eps);
  for (c = pc) mag_at(c) mag_sq(mag_xa - plug_notch_clearance, S, lid_thickness, S);
}
// One cap, flat on the bed at the origin
module mag_cap() cube([mag_cap_w, mag_cap_w, magnet_cap_thickness]);
// Caps in place in the block
module mag_caps_placed(top = mag_top) {
  for (c = top) mag_at(c) translate([mag_xa, mag_xa, mag_zc - magnet_cap_thickness]) mag_cap();
}
// Where texture is left off when magnet_texture is "flat"
module mag_flat_zones(lid = false) {
  if (corner_magnets && magnet_texture == "flat") {
    if (!lid) for (c = mag_top) mag_at(c) mag_sq(mag_xi - magnet_wall, S, mag_zc - magnet_wall, S);
    if (!lid) for (c = mag_top2) translate([0, 0, S]) mirror([0, 0, 1]) mag_at(c) mag_sq(mag_xi - magnet_wall, S, -2, mag_ze + magnet_wall + 2);
    for (c = lid ? mag_lid_pockets : mag_bot) mag_at(c) mag_sq(mag_xi - magnet_wall, S, -2, mag_ze + magnet_wall + 2);
  }
}
// A magnet that is too big for the cube
mag_too_big = mag_xa <= 0 || (magnet_top_corners && magnet_bottom_corners && !two_lids
  && mag_zf + mag_w > mag_zc - max(magnet_cap_thickness, magnet_cap_rim) - 0.4);
assert(!(corner_magnets && mag_too_big), "Magnet too big for this cube: the top and bottom pockets would run into each other. Use a smaller magnet or only top or only bottom corners.");
if (!corner_magnets && mag_too_big) echo("WARNING: magnet too big for this cube: top and bottom pockets may run into each other");
if (corner_magnets) {
  echo(str("Corner magnets: ", len(mag_active), " corners: ", [for (c = mag_active) mag_name(c)], "  caps to print: ", len(mag_top)));
  for (c = mag_corners) if (mag_wanted(c) && mag_is_blocked(c))
    echo(str("  no magnet at ", mag_name(c), ": blocked by a connector"));
  echo(str("  magnet ", magnet_diameter, " x ", magnet_thickness, " mm; chamber ", magnet_pocket, " mm, ", mag_off_side, " mm behind the side faces, ", mag_off_bed, " mm behind top and bottom; cap ", mag_cap_w, " x ", mag_cap_w, " x ", magnet_cap_thickness));
}

// ---------------------------------------------------------------------------
// Edge pockets, for blocks made of several cubes (used by the matrix and the battery block).
// A cube corner that lies on an outside wall beside a seam has no second wall. It gets a short wall stub of
// its own on the seam side, which makes it the same shape as a corner pocket: same cap, same socket.
// It also sits mag_d further from the seam, so magnet_wall is kept next to the seam groove.
// Drawn for kind "x" (outside wall +X, seam at +Y) after mag_at; kind "y" swaps X and Y.
// ---------------------------------------------------------------------------
mag_d = max(0, seam_w/2 + magnet_wall - mag_off_side);     // edge pockets move this far away from their seam
mag_stub = max(magnet_cap_thickness, mag_tt + 0.8);        // height of the wall stub above the cap seat
mag_edge_a0 = magnet_cap_rim > 0 ? mag_rim_x : mag_xa;
module edge_frame(k) { if (k == "x") children(); else mirror([1, -1, 0]) children(); }
module edge_add(k, top, bot) {
  for (c = top) mag_at(c) edge_frame(k) {
    translate([0, -mag_d, 0]) mag_shell_add([[1, 1, 1]], []);
    // the wall stub on the seam side (it joins the stub of the cube next door)
    translate([mag_edge_a0, ci/2 - mag_d, mag_zc - mag_stub])
      cube([ci/2 + eps - mag_edge_a0, S/2 - ci/2 + mag_d + eps, S - top_thickness - mag_zc + mag_stub + eps]);
  }
  for (c = bot) mag_at(c) edge_frame(k) {
    translate([mag_xa, mag_xa - mag_d, lid_thickness + 0.1])
      cube([ci/2 + groove_d + 0.2 - mag_xa, S/2 + eps - mag_xa + mag_d, mag_zf - lid_thickness - 0.1]);
    // 45 degree support growing out of the outside wall only
    hull() {
      translate([mag_xa, mag_xa - mag_d, mag_zf - eps]) cube([ci/2 + eps - mag_xa, S/2 + eps - mag_xa + mag_d, eps]);
      translate([ci/2, mag_xa - mag_d, mag_zf + mag_w - eps]) cube([eps, S/2 + eps - mag_xa + mag_d, eps]);
    }
  }
}
module edge_cut(k, top, bot) {
  for (c = top) mag_at(c) edge_frame(k) translate([0, -mag_d, 0]) mag_shell_cut([[1, 1, 1]], []);
  for (c = bot) mag_at(c) edge_frame(k) translate([0, -mag_d, 0]) mag_shell_cut([], [[1, 1, -1]]);
}
module edge_lid_cut(k, bot) for (c = bot) mag_at(c) edge_frame(k) {
  translate([mag_xi, mag_xi - mag_d, mag_zb]) cube([S, mag_xo - mag_xi, lid_thickness - mag_zb + eps]);
  translate([mag_xa - plug_notch_clearance, mag_xa - mag_d - plug_notch_clearance, lid_thickness])
    cube([S, S/2 + eps - (mag_xa - mag_d - plug_notch_clearance), S]);
}
module edge_caps_placed(k, top) for (c = top) mag_at(c) edge_frame(k) translate([0, -mag_d, 0]) mag_caps_placed([[1, 1, 1]]);
// The whole of a top pocket (cup, rim, wall stub), as a box: multi-cube files colour it in one filament.
// A corner pocket's box stops at the inside of the two box walls, so the outside colour pattern is not changed.
// An edge pocket's box runs on toward its seam: the file that uses it must cut it off at the inside of the outside walls.
module mag_cup_region(top, edge = false) for (c = top) mag_at(c)
  translate([mag_edge_a0 - (edge ? mag_d : 0) - 0.01, mag_edge_a0 - (edge ? mag_d : 0) - 0.01, mag_zc - mag_stub - 0.01])
    if (edge) cube([S, S, S]); else cube([ci/2 - mag_edge_a0 + 0.02, ci/2 - mag_edge_a0 + 0.02, S]);

// ---------------------------------------------------------------------------
// Solids
// ---------------------------------------------------------------------------
module shell_solid() {
  if (!two_lids) difference() {
    union() { shell_plain(); mag_shell_add(); }
    mag_shell_cut();
  }
  else difference() {
    union() {
      difference() { union() { shell_plain(); mag_shell_add(); } top_mirror() mag2_wall_cut(); }
      top_mirror() mag2_add();
    }
    mag_shell_cut();
  }
}
module shell_plain() {
  difference() {
    translate([-S/2, -S/2, 0]) cube([S, S, S]);
    // cavity
    translate([-ci/2, -ci/2, lid_thickness - eps]) cube([ci, ci, S - lid_thickness - (two_lids ? lid_thickness - eps : top_thickness) + eps]);
    if (two_lids) top_mirror() { top_recess(); snap_grooves(); if (pry_notch) pry_cut(); }
    // lid recess
    translate([-(S/2 - lid_skin), -(S/2 - lid_skin), -1]) cube([S - 2*lid_skin, S - 2*lid_skin, lid_thickness + 1]);
    conn_slots();
    snap_grooves();
    if (pry_notch) pry_cut();
  }
}

module pry_cut() {
  // small notch in the shell skin and lid edge on the south side, bottom face
  translate([-2, -S/2 - 1, -1]) cube([4, lid_skin + lid_clearance + 1.6, 1 + 0.8]);
}

// Clears the clip walls (plug) around the lip of the lid's own connector. Only above the lid plate; the plate keeps its plain slot.
module lid_lip_cut() {
  c = lid_lip_relief;
  if (on(lid_connector)) at_face(conn_faces[5])
    // runs on past both ends of the slot, so no thin leftover post stands in the plug corner behind the lip
    translate([-S, -conn_height/2 - c, lid_thickness]) cube([2*S, conn_height + 2*c, plug_height + bead_lead_h + 1]);
}
module lid_solid() {
  difference() {
    union() {
      translate([-lid_w/2, -lid_w/2, 0]) cube([lid_w, lid_w, lid_thickness]);
      difference() {
        plug();
        if (universal_lid) conn_all_possible_bodies(plug_notch_clearance);
        else conn_side_bodies(plug_notch_clearance);
      }
    }
    conn_slots();
    lid_lip_cut();
    mag_lid_cut();
    if (pry_notch) {
      if (universal_lid) for (r = [0, 90, 180, 270]) rotate([0, 0, r]) pry_cut();
      else pry_cut();
    }
  }
}

// ---------------------------------------------------------------------------
// The chosen pattern (see patterns.scad):
// [filaments, top slot, main slot, lid slot, color map top, color map side, texture top, side, bottom, keep "-" on bed faces]
// ---------------------------------------------------------------------------
// Squares along one edge of the chosen pattern (12, or 16 for grassy_dirt and gray_cobblestone)
pixels = len(pattern(block)[6]);
pxs = S / pixels;
bd_color = pattern(block);
// Stops on a misspelled block name. Files with blocks of their own set this to false.
block_check = true;
assert(!block_check || max([for (n = block_names) n == block ? 1 : 0]) == 1, str("There is no block called ", block, ". The names are in the menu of the block setting."));
// color_detail = "carved": one filament. Squares of the main color that touch another color become a groove around it.
function px_at(m, r, c, d) = r < 0 || c < 0 || r >= pixels || c >= pixels ? d : m[r][c];
function join(v, i = 0) = i >= len(v) ? "" : str(v[i], join(v, i + 1));
function carved(cm, tx, k) = [for (r = [0:pixels-1]) join([for (c = [0:pixels-1])
  cm[r][c] == k && max([for (o = [[1,0],[-1,0],[0,1],[0,-1]]) px_at(cm, r + o[0], c + o[1], k) == k ? 0 : 1]) == 1 ? "#" : tx[r][c]])];
plain_map = [for (r = [0:pixels-1]) join([for (c = [0:pixels-1]) "0"])];
bd_plain = detail_of(block) != "carved" || len(bd_color[0]) == 1 ? bd_color :
  [[bd_color[0][bd_color[2]]], 0, 0, 0, plain_map, plain_map,
   carved(bd_color[4], bd_color[6], bd_color[4][0][0]), carved(bd_color[5], bd_color[7], str(bd_color[2])), bd_color[8], bd_color[9]];
// snow_top: snow over the top and a band of it on the sides. It takes its own filament, or shares the one of a block that
// already has that color. Colors that the snow covers completely drop out of the list.
function hex_slot(v, hex, i = 0) = i >= len(v) ? len(v) : v[i][1] == hex ? i : hex_slot(v, hex, i + 1);
function snow_at(r, c) = r * 12 / pixels < (snow_edge == "flat" ? 3 : [4, 4, 3, 3, 2, 2, 2, 2, 3, 3, 4, 4][floor(c * 12 / pixels)]);
function seen(m, k) = max([for (r = m) for (c = r) c == str(k) ? 1 : 0]) == 1;
function snowed(b) = let(s = hex_slot(b[0], color_snow), all = s < len(b[0]) ? b[0] : concat(b[0], [["snow", color_snow]]),
    side = [for (r = [0:pixels-1]) [for (c = [0:pixels-1]) snow_at(r, c) ? str(s) : b[5][r][c]]],
    keep = [for (k = [0:len(all)-1]) if (k == s || k == b[2] || k == b[3] || seen(side, k)) k],
    new = [for (k = [0:len(all)-1]) len([for (q = keep) if (q < k) q])], digit = [for (k = new) str(k)])
  [[for (k = keep) all[k]], new[s], new[b[2]], new[b[3]],
   [for (r = [0:pixels-1]) join([for (c = [0:pixels-1]) digit[s]])],
   [for (r = side) join([for (c = r) digit[ord(c) - 48]])],
   [for (r = [0:pixels-1]) join([for (c = [0:pixels-1]) (2*r + c) % 9 < 2 && (r + c) % 4 != 3 ? "-" : "."])],
   [for (r = [0:pixels-1]) join([for (c = [0:pixels-1]) snow_at(r, c) ? "." : b[7][r][c]])], b[8], true];
bd = snow_top ? snowed(bd_plain) : bd_plain;
base_slots = bd[0];
function find_slot(slots, hex, i = 0) = i >= len(slots) ? -1 : slots[i][1] == hex ? i : find_slot(slots, hex, i + 1);
trace_color = trail_look == "red_dust" ? color_trail : color_signal;
trace_existing = find_slot(base_slots, trace_color);
slots = (red_dust_trail && trace_existing < 0) ? concat(base_slots, [[trail_look == "red_dust" ? "red dust" : "signal", trace_color]]) : base_slots;
trace_slot = trace_existing >= 0 ? trace_existing : len(slots) - 1;
top_slot = bd[1]; main_slot = bd[2]; lid_slot = bd[3];
// Trace the same color as the top can't show as color, so it becomes a recess instead
trace_as_relief = red_dust_trail && trace_slot == top_slot;
assert(len(slots) <= 4, "More than 4 filaments needed");
echo(str("Filaments: ", [for (i = [0:len(slots)-1]) str(i + 1, " = ", slots[i][0], " ", slots[i][1])], "  lid: ", slots[lid_slot][0]));

// ---------------------------------------------------------------------------
// Texture: shallow recesses from the face maps
// ---------------------------------------------------------------------------
// Faces: [kind, origin (face center), right u, up v, inward n]
pix_faces = [
  ["top",    [0, 0, S],      [1,0,0],  [0,1,0], [0,0,-1]],
  ["bottom", [0, 0, 0],      [-1,0,0], [0,1,0], [0,0,1]],
  ["side",   [S/2, 0, S/2],  [0,1,0],  [0,0,1], [-1,0,0]],
  ["side",   [-S/2, 0, S/2], [0,-1,0], [0,0,1], [1,0,0]],
  ["side",   [0, S/2, S/2],  [-1,0,0], [0,0,1], [0,-1,0]],
  ["side",   [0, -S/2, S/2], [1,0,0],  [0,0,1], [0,1,0]]
];
function face_tex(kind) = kind == "top" ? bd[6] : kind == "side" ? bd[7] : bd[8];
function pix_char(m, r, c) = (r < len(m) && c < len(m[r])) ? m[r][c] : ".";
function run_len(m, r, c, ch) = (c < pixels && pix_char(m, r, c) == ch) ? 1 + run_len(m, r, c+1, ch) : 0;
function run_starts(m, r, ch) = [for (c = [0:pixels-1])
  if (pix_char(m, r, c) == ch && (c == 0 || pix_char(m, r, c-1) != ch)) c];

// Texture only ever cuts in, so the block never grows past cube_size.
// Side faces: any depth works, because the walls just step in and out.
// Bed faces (block top, lid bottom): depths are whole layers, at most bed_texture_limit.
// When only one depth fits, every block still cuts its "#" pixels there; a block whose "-" pixels
// would blur the pattern at a single depth (such as a weave) leaves them flat.
bed_shallow = min(first_layer_height, bed_texture_limit);
bed_deep = first_layer_height + layer_height <= bed_texture_limit + 0.001 ? first_layer_height + layer_height : bed_shallow;
bed_levels = bed_deep > bed_shallow + 0.001 ? [["#", bed_deep], ["-", bed_shallow]]
           : bd[9] ? [["#", bed_shallow], ["-", bed_shallow]] : [["#", bed_shallow]];
function lvl_depth(kind, lv) = lv == "#" ? texture_deep : texture_shallow;

module side_texture_cuts() {
  m = face_tex("side");
  for (pf = pix_faces) if (pf[0] == "side")
    for (lv = ["#", "-"]) for (r = [0:pixels-1]) for (c0 = run_starts(m, r, lv)) {
      L = run_len(m, r, c0, lv);
      world_box(frame_box(pf[2], pf[3], pf[4], pf[1],
        [-S/2 + c0*pxs - eps, S/2 - (r+1)*pxs - eps, -1],
        [-S/2 + (c0+L)*pxs + eps, S/2 - r*pxs + eps, lvl_depth("side", lv)]));
    }
}
// 2D picture of one recess level of a top or bottom map, in world X/Y.
// flip = true for the bottom face, which is drawn as seen from below.
module map2d(m, lv, flip) {
  for (r = [0:pixels-1]) for (c0 = run_starts(m, r, lv)) {
    L = run_len(m, r, c0, lv);
    x0 = flip ? S/2 - (c0+L)*pxs : -S/2 + c0*pxs;
    translate([x0 - eps, S/2 - (r+1)*pxs - eps]) square([L*pxs + 2*eps, pxs + 2*eps]);
  }
}
// Where bed-face texture may go. Start from the outline of the second printed layer
// (the cube, minus the side texture right next to the bed, minus the connector hole)
// and pull it in by bed_rim. The strip that is left out stays solid in the first layer,
// so the walls of the layers above always have something to sit on.
module top_keep2d() {
  m = face_tex("side");
  offset(delta = -bed_rim) difference() {
    square(S, center = true);
    if (texture_on) for (pf = pix_faces) if (pf[0] == "side") for (lv = ["#", "-"]) for (c0 = run_starts(m, 0, lv)) {
      L = run_len(m, 0, c0, lv);
      bx = frame_box(pf[2], pf[3], pf[4], pf[1], [-S/2 + c0*pxs - eps, 0, -1], [-S/2 + (c0+L)*pxs + eps, 1, lvl_depth("side", lv)]);
      translate([bx[0][0], bx[0][1]]) square([bx[1][0] - bx[0][0], bx[1][1] - bx[0][1]]);
    }
    if (on(side_1_top)) rotate(atan2(ax_top[1], ax_top[0])) slot2d(conn_clearance + face_extra("top"));
  }
}
module lid_keep2d() {
  offset(delta = -bed_rim) difference() {
    square(lid_w, center = true);
    if (pry_notch) for (r = universal_lid ? [0, 90, 180, 270] : [0]) rotate(r)
      translate([-2, -S/2 - 1]) square([4, lid_skin + lid_clearance + 1.6]);
    if (on(lid_connector)) rotate(atan2(ax_bot[1], ax_bot[0])) slot2d(conn_clearance + face_extra("bottom"));
  }
}
module texture_cuts(for_lid = false) {
  if (for_lid) {
    // lid bottom: prints on the bed
    for (bl = bed_levels) translate([0, 0, -1]) linear_extrude(bl[1] + 1)
      intersection() { map2d(face_tex("bottom"), bl[0], true); lid_keep2d(); }
  } else {
    side_texture_cuts();
    // block top: prints on the bed
    for (bl = bed_levels) translate([0, 0, S - bl[1]]) linear_extrude(bl[1] + 1)
      intersection() { map2d(face_tex("top"), bl[0], false); top_keep2d(); }
    // rim around the lid: the last layers of the print, open upward, so nothing to support
    for (bl = bed_levels) translate([0, 0, -1]) linear_extrude(bl[1] + 1)
      map2d(face_tex("bottom"), bl[0], true);
  }
}
// Trace drawn as a recess (when the trace is the same filament as the top): bed-face rules apply
module trace_relief() {
  translate([0, 0, S - bed_deep]) linear_extrude(bed_deep + 1) intersection() { trace2d(); top_keep2d(); }
}

// ---------------------------------------------------------------------------
// Color regions. Colors go through the full wall thickness so the printer
// only swaps filament in the layers where the outside color changes.
// ---------------------------------------------------------------------------
// Which filament each part of the shell gets:
//   the outer ring (wall thick, full height)  the side color map
//   the top slab inside that ring             the top color map, top_color_depth deep
//   everything under the top slab (magnet cups, switch boss, pins)  the top color, so it adds no filament changes
//   all the rest                              the main color
core_z = mag_zc - mag_stub - 0.01;
hair = 0.003;               // color zones stop this far from the walls and edges of the shell, so no flat sheet is left there
side_digits = bd[5]; top_digits = bd[4];
module color_ring(k) {
  for (pf = pix_faces) if (pf[0] == "side") for (r = [0:pixels-1]) for (c0 = run_starts(side_digits, r, str(k))) {
    L = run_len(side_digits, r, c0, str(k));
    world_box(frame_box(pf[2], pf[3], pf[4], pf[1],
      [-S/2 + c0*pxs - hair, S/2 - (r+1)*pxs - (r == pixels-1 ? 1 : hair), -eps],
      [-S/2 + (c0+L)*pxs + hair, S/2 - r*pxs + (r == 0 ? 1 : hair), wall + hair]));
  }
}
module color_top(k) {
  d = top_color_depth <= 0 ? top_thickness : min(top_color_depth, top_thickness);
  translate([0, 0, S - d]) linear_extrude(d + 1) intersection() {
    offset(delta = -hair) map2d(top_digits, str(k), false);
    square(ci + 2*eps, center = true);
  }
  // below the pattern the top slab is one color, so only the first layers need more than one filament
  if (k == top_slot && d < top_thickness) translate([-ci/2 - eps, -ci/2 - eps, S - top_thickness]) cube([ci + 2*eps, ci + 2*eps, top_thickness - d + eps]);
}
// The space under the top that takes the top color. Blocks made of several cubes redefine this for their whole inside.
module color_core() { translate([-ci/2 + hair, -ci/2 + hair, core_z]) cube([ci - 2*hair, ci - 2*hair, S - top_thickness - core_z + eps]); }
// Copies the color maps over every cube of a block. Blocks made of several cubes redefine this too.
module color_cubes() { children(); }
module color_region(k) {
  difference() {
    color_cubes() { color_ring(k); color_top(k); }
    if (k != top_slot) color_core();
  }
  if (k == top_slot) color_core();
}
// The part of a shell (the child) that prints in pattern filament k
module color_part(k) {
  n = len(base_slots);
  difference() {
    if (k == main_slot) children();
    else intersection() { children(); color_region(k); }
    if (n > 1) for (j = [0:n-1]) if (j != main_slot && (k == main_slot || j > k)) color_region(j);
  }
}

// Yellow track (trail_look = "yellow_track"), drawn ONLY on the top face (side 1), in world X/Y. Each track leaves the center pad, steps sideways by
// trail_jog at 45 degrees, comes back, and meets the middle of its edge, so it lines up with the track on the next cube.
trace_sides = [for (sd = [[2, trail_to_side_2, 0], [3, trail_to_side_3, -90], [4, trail_to_side_4, 180], [5, trail_to_side_5, 90]]) if (sd[1]) sd[2]];
module trace_track2d() {
  j = min(trail_jog, S/2 - trail_pad/2 - 2.4);
  y0 = trail_pad/2 - 0.5; y3 = S/2 - 1.2;
  pts = j <= 0 ? [[0, y0], [0, S/2 + 1]] : let(m = (S/2 + trail_pad/2) / 2)
    [[min(j, trail_pad/2 - trail_width/2), y0], [j, y0 + max(0, j - (trail_pad/2 - trail_width/2)) + 0.01], [j, max(y3 - j, y0 + 0.5)], [0, y3], [0, S/2 + 1]];
  for (i = [0:len(pts)-2]) hull() for (p = [pts[i], pts[i+1]]) translate(p) circle(d = trail_width, $fn = 8);
}
// Red dust: a blob in the center and a poured-looking trail to the middle of each edge you pick. In between it waves a
// little, never more than 5 mm to either side of the straight line.
function edge_mid(side) = side == 2 ? [0, S/2] : side == 3 ? [S/2, 0] : side == 4 ? [0, -S/2] : [-S/2, 0];
wavy_sides = [for (sd = [[2, trail_to_side_2], [3, trail_to_side_3], [4, trail_to_side_4], [5, trail_to_side_5]]) if (sd[1]) sd[0]];
trail_wander_c = min(trail_wander, 5 - trail_width * 0.6 - 0.3);   // keeps every trail inside the lane
module wavy_track2d(sd) {
  u = edge_mid(sd) / (S/2); perp = [-u[1], u[0]];
  n = 24;
  rr = rands(0, 1, n + 5 + 3*6, trail_seed * 31 + sd * 7);
  f1 = 1.0 + rr[n+1]; f2 = 2.5 + 1.5 * rr[n+2];
  function off(t) = sin(180 * t) * trail_wander_c * (0.65 * sin(360 * (f1 * t + rr[n+3])) + 0.35 * sin(360 * (f2 * t + rr[n+4])));
  pts = concat([for (i = [0:n]) let(t = i / n) u * (S/2) * t + perp * off(t)], [u * (S/2 + 1)]);
  rad = concat([for (i = [0:n]) trail_width / 2 * (0.85 + 0.3 * rr[i])], [trail_width / 2]);
  intersection() {
    // the lane: 5 mm either side of the straight line
    translate(u * S/4) square([abs(u[0]) * S/2 + abs(u[1]) * 10 + 2, abs(u[1]) * S/2 + abs(u[0]) * 10 + 2], center = true);
    union() {
      for (i = [0:n]) hull() {
        translate(pts[i]) circle(r = rad[i], $fn = 20);
        translate(pts[i+1]) circle(r = rad[i+1], $fn = 20);
      }
      if (trail_specks > 0) for (k = [0:trail_specks-1]) let(b = n + 5 + 3*k, t = 0.25 + 0.6 * rr[b], sgn = rr[b+1] < 0.5 ? -1 : 1)
        translate(u * (S/2) * t + perp * (off(t) + sgn * (trail_width * 0.5 + 0.7 + 0.8 * rr[b+2])))
          circle(r = 0.3 + 0.2 * rr[b+2], $fn = 12);
    }
  }
}
module wavy_trail2d() {
  intersection() {
    square(S - 2*eps, center = true);
    union() {
      // center blob: a main puddle plus a few lumps
      circle(r = trail_blob_radius, $fn = 40);
      lumps = rands(0, 1, 18, trail_seed);
      for (i = [0:5]) {
        ang = lumps[3*i] * 360; d = trail_blob_radius * (0.5 + 0.3 * lumps[3*i+1]);
        translate([d * cos(ang), d * sin(ang)]) circle(r = trail_blob_radius * (0.35 + 0.2 * lumps[3*i+2]), $fn = 24);
      }
      for (sd = wavy_sides) wavy_track2d(sd);
    }
  }
}
module trace2d() { if (trail_look == "red_dust") wavy_trail2d(); else straight_trace2d(); }
module straight_trace2d() {
  intersection() {
    square(S - 2*eps, center = true);
    difference() {
      union() {
        square(trail_pad, center = true);
        for (a = trace_sides) rotate(a) trace_track2d();
      }
      if (trail_pad_hole > 0) square(trail_pad_hole, center = true);
    }
  }
}
trace_color_on = red_dust_trail && !trace_as_relief;
trace_thin_on = trace_color_on && trail_skin > 0 && trail_skin < top_thickness - 0.19;
// trail_depth 0: red through the full top, so the ribs and the rim over the trail are red too and pass
// light. trail_red_skin_only: red only as deep as trail_skin (ribs and rim in the top's colour).
trace_d_full = trail_depth > 0 ? trail_depth : (trail_red_skin_only && trace_thin_on) ? trail_skin : top_thickness + 2*eps;
// With two lids the trail's light path is in the top lid. On the sleeve's rim the red is only a few
// layers deep, so it does not run down into the lid seat (hidden, and extra filament changes).
trace_d = two_lids ? min(trace_d_full, max(first_layer_height, trail_skin > 0 ? trail_skin : 0.6)) : trace_d_full;
// Full depth away from the cube's edges; only a thin top layer within trail_edge_skin of an edge,
// so the trace reaches the edge on the top face without showing on the side faces.
module region_trace(depth) {
  translate([0, 0, S - depth]) linear_extrude(depth + 1)
    intersection() { trace2d(); square(S - 2*trail_edge_skin, center = true); }
  translate([0, 0, S - min(depth, first_layer_height)]) linear_extrude(min(depth, first_layer_height) + 1) trace2d();
}

// The bed face stays flat (no texture) on the trail and a little around it, so the first layer of the
// trail is solid red against the build plate.
module trace_flat_zone() {
  if (trace_color_on) translate([0, 0, S - 1]) linear_extrude(2) offset(delta = trail_flat_margin) trace2d();
}
// Hollow on the inside of the top over the trail: leaves trail_skin of red, with a grid of thin ribs
// (like slicer infill). It opens into the box, so it prints without support. Stays clear of the walls,
// the top connector and the corner magnet cups. With two lids the hollow is in the top lid, inside
// its plug walls, and the top lid gets no centre post (the light and the LED need that room).
// The top lid's post: not with a top or lid connector, and under a trace trail only when the cube has no
// connector at all (then there is no LED inside that needs the room).
any_conn = len([for (f = conn_faces) if (f[1]) 1]) > 0;
top_post_on = two_lids && top_lid_post && !on(side_1_top) && !on(lid_connector) && (!red_dust_trail || !any_conn);
trace_thin_w = two_lids ? ci - 2 * (plug_clearance + plug_wall + 0.4) : ci - 1.2;
module trace_thin2d() {
  keep = corner_magnets && magnet_top_corners ? magnet_pocket + magnet_cup_wall + (two_lids ? 1.0 : 0.6) : 0;
  difference() {
    intersection() { offset(delta = -trail_rim) trace2d(); square(trace_thin_w, center = true); }
    if (trail_rib > 0) for (a = [45, -45]) rotate(a) for (i = [-ceil(S / trail_rib_gap) : ceil(S / trail_rib_gap)])
      translate([i * trail_rib_gap - trail_rib / 2, -S]) square([trail_rib, 2 * S]);
    if (on(side_1_top)) rotate(atan2(ax_top[1], ax_top[0])) offset(delta = 1.6) slot2d(conn_clearance);
    if (top_post_on) for (r = [0, 90]) rotate(r) square([top_post_width + 0.8, top_post_wall + 0.8], center = true);   // the post stands on solid lid
    if (keep > 0) for (sx = [-1, 1], sy = [-1, 1]) translate([sx * (ci / 2 - keep / 2), sy * (ci / 2 - keep / 2)]) square(keep + 0.02, center = true);
  }
}
module trace_thin_cut() {
  // no hollow under the two-lid post: such a cube has no connector, so no light inside to let through
  if (trace_thin_on && !top_post_on) translate([0, 0, S - top_thickness - 1]) linear_extrude(top_thickness - trail_skin + 1) trace_thin2d();
}

// ---------------------------------------------------------------------------
// Bodies
// ---------------------------------------------------------------------------
module shell_textured() {
  difference() {
    shell_solid();
    difference() {
      union() {
        if (texture_on) texture_cuts();
        if (trace_as_relief) trace_relief();
      }
      mag_flat_zones();
      trace_flat_zone();
    }
    if (!two_lids) trace_thin_cut();
  }
}
module lid_textured() { difference() { lid_solid(); difference() { if (texture_on) texture_cuts(for_lid = true); mag_flat_zones(lid = true); } } }

module body_trace()  { if (red_dust_trail && !trace_as_relief) intersection() { shell_textured(); region_trace(trace_d); } }
// All of the shell that prints in filament slot k (0-based)
module shell_slot(k) {
  if (red_dust_trail && !trace_as_relief && trace_slot == k) body_trace();
  if (k < len(base_slots)) difference() {
    color_part(k) shell_textured();
    if (red_dust_trail && !trace_as_relief) region_trace(trace_d);
  }
}

// ---------------------------------------------------------------------------
// Two lids (two_lids = true). The top end of the sleeve is the bottom end turned over, changed where it
// has to be so that the sleeve still prints top-down without support:
//  - the top lid sits on a 45 degree seat (a flat seat would hang in the air on that end);
//  - a top magnet chamber has a 45 degree ceiling growing out of the two box walls, and its two
//    inside walls stand on the TOP LID instead of hanging in the sleeve.
// Everything in this section is drawn in the turned-over frame (z = 0 at the block top) and placed by top_mirror().
// ---------------------------------------------------------------------------
module top_mirror() translate([0, 0, S]) mirror([0, 0, 1]) children();
lid_ch = wall - lid_skin;                 // height and width of the 45 degree seat
top_zl = lid_thickness - lid_ch;          // where the seat starts
module top_recess() {
  r = S/2 - lid_skin;
  translate([-r, -r, -1]) cube([2*r, 2*r, top_zl + 1]);
  hull() { translate([-r, -r, top_zl - eps]) cube([2*r, 2*r, eps]); translate([-ci/2, -ci/2, lid_thickness]) cube([ci, ci, eps]); }
}
// chamber: cut from the sleeve walls
module mag2_wall_cut() for (c = mag_top2) mag_at(c) {
  mag_sq(mag_xi, mag_xo, top_zl, mag_ze - top_zl);
  if (mag_tb > 0) hull() { mag_sq(mag_xi, mag_xo, top_zl); mag_sq(mag_xi, S/2 - lid_skin, top_zl - mag_tb - eps); }
  // inside the walls the chamber closes at 45 degrees
  if (mag_tt > 0) hull() { mag_sq(mag_xi, mag_xo, mag_ze - eps); mag_sq(mag_xi, ci/2, mag_ze + mag_tt); }
}
// chamber ceiling: two wedges growing out of the box walls at 45 degrees
module mag2_wedges(grow = 0) {
  T = mag_ze + mag_w + magnet_cup_wall;
  hull() { translate([ci/2, mag_xa - grow, mag_ze]) cube([eps, mag_w + eps + grow, T - mag_ze]); translate([mag_xa - grow, mag_xa - grow, mag_ze + mag_w + grow]) cube([eps, mag_w + eps + grow, magnet_cup_wall]); }
  hull() { translate([mag_xa - grow, ci/2, mag_ze]) cube([mag_w + eps + grow, eps, T - mag_ze]); translate([mag_xa - grow, mag_xa - grow, mag_ze + mag_w + grow]) cube([mag_w + eps + grow, eps, magnet_cup_wall]); }
}
module mag2_add() for (c = mag_top2) mag_at(c) difference() { mag2_wedges(); mag_corbel_trim(c, true); }
// the two inside walls of each top chamber, standing on the top lid, cut to follow the ceiling
mag2_gap = 0.25;
module mag2_lid_walls() for (c = mag_top2) mag_at(c) difference() {
  union() {
    translate([mag_xa, mag_xa, lid_thickness - eps]) cube([ci/2 - plug_clearance - mag_xa, mag_xi - mag_xa, mag_ze + mag_w - lid_thickness]);
    translate([mag_xa, mag_xa, lid_thickness - eps]) cube([mag_xi - mag_xa, ci/2 - plug_clearance - mag_xa, mag_ze + mag_w - lid_thickness]);
  }
  translate([0, 0, -mag2_gap]) mag2_wedges(1);
}
mag_top_lid_pockets = [for (c = mag_corners) if (c[2] > 0 && two_lids && corner_magnets && magnet_top_corners && !mag_blocked_by(mag_mz(conn_faces[4]), [c[0], c[1], -1])) c];
mag_top_lid_plug_cuts = [for (c = mag_corners) if (c[2] > 0 && two_lids && corner_magnets && magnet_top_corners) c];
module top_lid_solid() {
  r = lid_w/2;
  difference() {
    top_mirror() union() {
      difference() {
        union() {
          translate([-r, -r, 0]) cube([2*r, 2*r, top_zl + lid_clearance]);
          hull() { translate([-r, -r, top_zl + lid_clearance - eps]) cube([2*r, 2*r, eps]); translate([-ci/2, -ci/2, lid_thickness - eps]) cube([ci, ci, eps]); }
          difference() { plug(); conn_all_possible_bodies(plug_notch_clearance); }
        }
        mag_lid_cut(mag_top_lid_pockets, mag_top_lid_plug_cuts);
        if (pry_notch) pry_cut();
      }
      mag2_lid_walls();
      // post down to the bottom lid (a cross: stiff, and it prints standing on the lid)
      if (top_post_on) for (r = [0, 90]) rotate([0, 0, r])
        translate([-top_post_width/2, -top_post_wall/2, lid_thickness - eps]) cube([top_post_width, top_post_wall, S - 2*lid_thickness - top_post_gap + eps]);
    }
    conn_slots();
    // room around the square lip of the top connector
    if (on(side_1_top)) at_face(conn_faces[4])
      translate([-S, -conn_height/2 - lid_lip_relief, lid_thickness]) cube([2*S, conn_height + 2*lid_lip_relief, plug_height + bead_lead_h + 1]);
  }
}
module top_lid_textured() {
  difference() {
    top_lid_solid();
    difference() { union() { if (texture_on) texture_cuts(); if (trace_as_relief) trace_relief(); } mag_flat_zones(); trace_flat_zone(); }
    trace_thin_cut();
  }
}
// The top lid prints in the color of the top; the pattern on it and a trail add their own filaments.
module top_lid_slot(k) {
  n = len(base_slots);
  if (red_dust_trail && !trace_as_relief && trace_slot == k) intersection() { top_lid_textured(); region_trace(trace_d_full); }
  if (k < n) difference() {
    if (k == top_slot) top_lid_textured(); else intersection() { top_lid_textured(); color_top(k); }
    if (n > 1) for (j = [0:n-1]) if (j != top_slot && (k == top_slot || j > k)) color_top(j);
    if (red_dust_trail && !trace_as_relief) region_trace(trace_d_full);
  }
}
module place_top_lid() {
  if (print_orientation) translate([-(S + 6), 0, S]) rotate([180, 0, 0]) children();
  else children();
}

// Print placement: shell flipped onto its top, lid flat beside it.
module place_shell() {
  if (print_orientation) translate([0, 0, S]) rotate([180, 0, 0]) children();
  else children();
}
module place_lid() {
  if (print_orientation) translate([S + 6, 0, 0]) children();
  else children();
}

// render() makes OpenSCAD compute the real solid for each color before drawing it.
// Without it the quick preview (F5) smears the colors across every textured face.
module colored_assembly(dz = 0) {
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell_slot(k);
  translate([0, 0, -dz]) color(slots[lid_slot][1]) render(convexity = 10) lid_textured();
  if (two_lids) translate([0, 0, dz]) for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) top_lid_slot(k);
  color("#e8e8e8") mag_caps_placed();
}
// Caps laid out flat for printing, in a row in front of the lid
module place_caps() {
  for (i = [0:1:len(mag_top)-1]) translate([S + 6 - S/2 + i * (mag_cap_w + 2), -S/2 - 6 - mag_cap_w, 0]) children();
}

// ---------------------------------------------------------------------------
// Collision check: warns when two connector slots, or a slot and the snap
// hardware, try to use the same space. Boxes are conservative (axis aligned).
// ---------------------------------------------------------------------------
// Each connector claims its hole through the wall plus its body (nominal size, full depth)
function conn_boxes(f) = let(fr = face_frame(f), wt = face_wall(f[0]))
  [ frame_box(fr[0], fr[1], fr[2], fr[3], [-cw/2, -ch/2, 0], [cw/2, ch/2, wt]),
    frame_box(fr[0], fr[1], fr[2], fr[3], [-conn_length/2, -conn_height/2, 0], [conn_length/2, conn_height/2, conn_depth]) ];
function overlap(A, B) = A[0][0] < B[1][0] - eps && B[0][0] < A[1][0] - eps &&
                         A[0][1] < B[1][1] - eps && B[0][1] < A[1][1] - eps &&
                         A[0][2] < B[1][2] - eps && B[0][2] < A[1][2] - eps;
enabled = [for (f = conn_faces) if (f[1]) f];
conn_hits = [for (i = [0:1:len(enabled)-1], j = [0:1:len(enabled)-1]) if (i < j)
  let(bi = conn_boxes(enabled[i]), bj = conn_boxes(enabled[j]))
  if (len([for (x = bi, y = bj) if (overlap(x, y)) 1]) > 0) str(enabled[i][0], " / ", enabled[j][0])];
// The plug is notched around connectors automatically; warn only if a connector body reaches the groove band
groove_box_lo = hold_z(ci/2);
groove_box_hi = bead_hi + groove_clearance + groove_d;
snap_hits = [for (f = enabled) if (f[0] != "top" && f[0] != "bottom")
  let(b = conn_boxes(f)[1]) if (b[0][2] < groove_box_hi && b[1][2] > groove_box_lo) str(f[0], " reaches the snap groove band (plug is notched there automatically)")];
for (h = conn_hits) echo(str("WARNING: connector collision: ", h));
for (h = snap_hits) echo(str("NOTE: ", h));
if (len(conn_hits) == 0) echo("Connector layout OK: no collisions");
echo(str("Plug wall flex: ", bead_depth - bead_trim - plug_clearance, " mm"));
echo(str("Cavity: ", ci, " x ", ci, " x ", S - lid_thickness - top_thickness, " mm"));

// ---------------------------------------------------------------------------
// Dispatch
// ---------------------------------------------------------------------------
if (!cube_standalone) { }
else if (part == "assembled") colored_assembly(0);
else if (part == "exploded") colored_assembly(S * 0.9);
else if (part == "plate") {
  place_shell() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) shell_slot(k);
  place_lid() color(slots[lid_slot][1]) render(convexity = 10) lid_textured();
  place_caps() color("#e8e8e8") mag_cap();
  if (two_lids) place_top_lid() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) top_lid_slot(k);
}
else if (part == "magnet_cap") mag_cap();
else if (part == "top_lid") { if (two_lids) place_top_lid() render(convexity = 10) top_lid_textured(); else echo("top_lid: turn on two_lids first"); }
else if (len(part) == 15 && part[0] == "t") { for (k = [1:4]) if (two_lids && part == str("top_lid_color_", k) && k <= len(slots)) place_top_lid() color(slots[k-1][1]) render(convexity = 10) top_lid_slot(k - 1); }
// diagonal cut through two opposite corners, to look into the chambers
else if (part == "magnet_section") difference() { colored_assembly(0); rotate([0, 0, 45]) translate([-2*S, 0, -1]) cube([4*S, 2*S, S + 2]); }
else if (part == "lid") place_lid() color(slots[lid_slot][1]) render(convexity = 10) lid_textured();
else if (part == "section") difference() { colored_assembly(0); translate([-S, 0, -1]) cube([2*S, S, S + 2]); }
else for (k = [1:4]) if (part == str("shell_color_", k) && k <= len(slots)) place_shell() color(slots[k-1][1]) render(convexity = 10) shell_slot(k - 1);
