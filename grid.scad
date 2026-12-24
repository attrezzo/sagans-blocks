// Sagan's Blocks: Grid: several cubes printed as ONE piece, one cube tall (for example 3 x 3 or 4 x 4), with one snap lid, a groove
// at every seam so it still reads as separate blocks, and loose corner magnets at every cube corner on the outside edge.
//
// Frame: origin = center of the BOTTOM (lid) face of the whole grid. X = east/west, Y = north/south, Z = up.
// Printing: the shell prints upside down (top faces on the bed), the lid flat with its outside face on the bed.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

// The cube itself comes from the base block file in the same folder; a change there changes this block too.
include <base-cube.scad>

/* [Grid] */
// What to render. shell_color_N = one filament's body of the shell (load them together as one object); lid; magnet_cap (print as many as the console says).
part = "assembled"; // [assembled, exploded, plate, shell_color_1, shell_color_2, shell_color_3, shell_color_4, lid, magnet_cap, section]
// Cubes along X (east/west)
cubes_x = 3; // [1:1:6]
// Cubes along Y (north/south)
cubes_y = 3; // [1:1:6]
// (the groove between cubes, seam_w and seam_d, is set in settings.scad)
// Which block the cubes are
block = "shoreline"; // [shoreline, cobblestone, power_cell, plasma_pool, rift_stone, chevron_stone, seed_stone, lantern_tile, fern_cap, scallop_cap, driftwood, facet_rock, ice_ledge, strata, star_glass, button_cap, boards, grassy_dirt, gray_cobblestone, dirt, molten_rock, ember_crust, cinder_rock, amber_ore, glow_crystal, moss_cinder, lichen_cinder, log, shard_ore, snowcap, sandstone, night_glass, mushroom, planks, red_dust_block]
// Loose magnets at every cube corner on the outside edge of the grid. Corners inside the grid never get one.
grid_magnets = true;
// Top corners: open cups, the magnet drops in and a printed cap is glued into the socket on top
grid_magnets_top = true;
// Bottom corners: closed by the lid
grid_magnets_bottom = true;
// Ribs under the top, along every seam between cubes, so the top of a large base does not flex when someone leans on it
grid_ribs = true;
// In the middle of the base the ribs reach down to just above the lid, so a foot on the top pushes through the ribs and the lid onto the floor instead of bending the top
ribs_to_lid = true;
// Gap between those ribs and the lid (mm)
rib_lid_gap = 0.3; // [0.1:0.05:1]
// How far the ribs hang down near the outside walls, where the lid's clip walls and the magnet chambers are (mm)
rib_height = 6; // [2:0.5:10]
// Rib thickness (mm)
rib_thickness = 1.6; // [0.8:0.2:3]

/* [Magnetic connectors] */
// These six settings apply to EVERY cube. A side hole only appears where that side of the cube is an outside wall of the grid.
// Side 1: top of every cube
side_1_top = "none"; // [none, male, female]
// Side 2: north (+Y) outside wall
side_2_north = "none"; // [none, male, female]
// Side 3: east (+X) outside wall
side_3_east = "none"; // [none, male, female]
// Side 4: south (-Y) outside wall
side_4_south = "none"; // [none, male, female]
// Side 5: west (-X) outside wall
side_5_west = "none"; // [none, male, female]
// Lid of every cube, seen from below
lid_connector = "none"; // [none, male, female]

/* [Hidden] */
// Settings of the base block that this file fixes (everything else follows base-cube.scad):
cube_standalone = false;
two_lids = false;   // this block has one lid; the base cube option must not leak in
assert(!two_lids, "grid.scad has one lid: leave two_lids off");
corner_magnets = false;       // the grid places the magnet pockets itself
magnet_texture = "keep";      // the pockets always keep magnet_wall under the deepest texture

// ===========================================================================
// Grid: joins cubes_x by cubes_y copies of the base block into one shell and one lid.
// ===========================================================================
NX = cubes_x; NY = cubes_y;
BX = NX * S; BY = NY * S;                      // grid size along X and Y
function cx(i) = -BX/2 + S/2 + i*S;            // centre of cube column i
function cy(j) = -BY/2 + S/2 + j*S;            // centre of cube row j
seams_x = [for (i = [1:1:NX-1]) -BX/2 + i*S];
seams_y = [for (j = [1:1:NY-1]) -BY/2 + j*S];
in_x = BX/2 - wall; in_y = BY/2 - wall;        // inner wall faces
top_in = S - top_thickness;                    // inside face of the top
module per_cube() for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) children();

// Corner magnets. A cube corner on the outside of the grid is one of two kinds:
//   "corner": at a corner of the whole grid, two outside walls. Uses the cube code as it is.
//   "x" / "y": on an outside wall (the X or the Y one) beside a seam. There is no second wall there, so the pocket
//              gets a short wall stub of its own on the seam side. That makes it the same shape as a corner pocket:
//              same cap, same socket. It also sits a little further from the seam, so magnet_wall is kept next to the groove.
function m_out(i, j, name) = name == "east" ? i == NX-1 : name == "west" ? i == 0 : name == "north" ? j == NY-1 : name == "south" ? j == 0 : true;
function m_blocked(i, j, c) = len([for (f = conn_faces) if (m_out(i, j, f[0]) && mag_blocked_by(f, c)) 1]) > 0;
function corner_kind(i, j, sx, sy) = let(ox = sx < 0 ? i == 0 : i == NX-1, oy = sy < 0 ? j == 0 : j == NY-1)
  ox && oy ? "corner" : ox ? "x" : oy ? "y" : "none";
function m_on(z) = grid_magnets && (z > 0 ? grid_magnets_top : grid_magnets_bottom);
function m_list(i, j, z, kind) = !m_on(z) ? [] : [for (sx = [-1, 1], sy = [-1, 1])
  let(c = [sx, sy, z]) if (corner_kind(i, j, sx, sy) == kind && !m_blocked(i, j, c)) c];
kinds = ["corner", "x", "y"];
n_top = len([for (i = [0:NX-1], j = [0:NY-1], k = kinds, c = m_list(i, j, 1, k)) 1]);
n_bot = len([for (i = [0:NX-1], j = [0:NY-1], k = kinds, c = m_list(i, j, -1, k)) 1]);
n_skip = len([for (i = [0:NX-1], j = [0:NY-1], z = [1, -1], sx = [-1, 1], sy = [-1, 1])
  if (m_on(z) && corner_kind(i, j, sx, sy) != "none" && m_blocked(i, j, [sx, sy, z])) 1]);
echo(str("Grid ", NX, " x ", NY, ": ", BX, " x ", BY, " x ", S, " mm. Magnets: ", n_top, " top (caps to print: ", n_top, "), ", n_bot, " bottom; ", n_skip, " skipped beside a connector hole"));

// (the edge pocket modules edge_add, edge_cut, edge_lid_cut and edge_caps_placed come from the base block)

module seam_grooves(lid = false) {
  for (x = seams_x) {
    if (lid) translate([x - seam_w/2, -BY, -1]) cube([seam_w, 2*BY, 1 + seam_d]);
    else {
      translate([x - seam_w/2, -BY, S - seam_d]) cube([seam_w, 2*BY, 1 + seam_d]);
      for (s = [-1, 1]) translate([x - seam_w/2, s > 0 ? BY/2 - seam_d : -BY/2 - 1, -1]) cube([seam_w, seam_d + 1, S + 2]);
    }
  }
  for (y = seams_y) {
    if (lid) translate([-BX, y - seam_w/2, -1]) cube([2*BX, seam_w, 1 + seam_d]);
    else {
      translate([-BX, y - seam_w/2, S - seam_d]) cube([2*BX, seam_w, 1 + seam_d]);
      for (s = [-1, 1]) translate([s > 0 ? BX/2 - seam_d : -BX/2 - 1, y - seam_w/2, -1]) cube([seam_d + 1, seam_w, S + 2]);
    }
  }
}

// The whole shell, one solid. The magnet chambers are added after the cavity is cut, so the cavity does not wipe them out.
module grid_shell() {
  difference() {
    union() {
      difference() {
        union() {
          per_cube() shell_textured();
          // fill the texture pockets on touching faces
          for (x = seams_x) translate([x - texture_deep - 0.05, -BY/2, 0]) cube([2*(texture_deep + 0.05), BY, S]);
          for (y = seams_y) translate([-BX/2, y - texture_deep - 0.05, 0]) cube([BX, 2*(texture_deep + 0.05), S]);
        }
        // one open cavity and one lid recess
        translate([-in_x, -in_y, lid_thickness - eps]) cube([2*in_x, 2*in_y, S - lid_thickness - top_thickness + eps]);
        translate([-(BX/2 - lid_skin), -(BY/2 - lid_skin), -1]) cube([BX - 2*lid_skin, BY - 2*lid_skin, lid_thickness + 1]);
      }
      for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
        mag_shell_add(m_list(i, j, 1, "corner"), m_list(i, j, -1, "corner"));
        for (k = ["x", "y"]) edge_add(k, m_list(i, j, 1, k), m_list(i, j, -1, k));
      }
      // ribs under the top along the seams, from outside wall to outside wall (they stand straight up when printing)
      if (grid_ribs) {
        for (x = seams_x) translate([x - rib_thickness/2, -in_y - eps, S - top_thickness - rib_height]) cube([rib_thickness, 2*in_y + 2*eps, rib_height + eps]);
        for (y = seams_y) translate([-in_x - eps, y - rib_thickness/2, S - top_thickness - rib_height]) cube([2*in_x + 2*eps, rib_thickness, rib_height + eps]);
        // the tall middle part, between the centres of the outside cubes
        if (ribs_to_lid) {
          z0 = lid_thickness + rib_lid_gap;
          if (NY > 1) for (x = seams_x) translate([x - rib_thickness/2, -(BY/2 - S/2), z0]) cube([rib_thickness, BY - S, S - top_thickness - z0 + eps]);
          if (NX > 1) for (y = seams_y) translate([-(BX/2 - S/2), y - rib_thickness/2, z0]) cube([BX - S, rib_thickness, S - top_thickness - z0 + eps]);
        }
      }
    }
    seam_grooves();
    for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
      mag_shell_cut(m_list(i, j, 1, "corner"), m_list(i, j, -1, "corner"));
      for (k = ["x", "y"]) edge_cut(k, m_list(i, j, 1, k), m_list(i, j, -1, k));
    }
  }
}
// Color regions: every cube carries the pattern; the space under the top takes the top color
module color_cubes() per_cube() children();
module color_core() translate([-in_x + hair, -in_y + hair, core_z]) cube([2*in_x - 2*hair, 2*in_y - 2*hair, S - top_thickness - core_z + eps]);
m_trace = red_dust_trail && !trace_as_relief;
module m_reg_trace() per_cube() region_trace(trace_d);
module grid_slot(k) {
  if (m_trace && trace_slot == k) intersection() { grid_shell(); m_reg_trace(); }
  if (k < len(base_slots)) difference() { color_part(k) grid_shell(); if (m_trace) m_reg_trace(); }
}

// The lid: one cube lid per cube, joined; the clip walls inside the grid are removed (nothing to clip into)
module grid_lid() {
  fill = (S - lid_w) / 2 + eps;
  mid = S/2 - plug_o + plug_wall + bead_depth + 0.1;
  difference() {
    union() {
      per_cube() lid_textured();
      for (x = seams_x) translate([x - fill, -(BY/2 - lid_skin - lid_clearance), 0]) cube([2*fill, BY - 2*(lid_skin + lid_clearance), lid_thickness]);
      for (y = seams_y) translate([-(BX/2 - lid_skin - lid_clearance), y - fill, 0]) cube([BX - 2*(lid_skin + lid_clearance), 2*fill, lid_thickness]);
      // close the pry notches that faced a seam
      if (pry_notch) for (x = seams_x, j = [0:NY-1]) translate([x - fill - 1.7, cy(j) - 2.2, 0]) cube([2*fill + 3.4, 4.4, lid_thickness]);
      if (pry_notch) for (y = seams_y, i = [0:NX-1]) translate([cx(i) - 2.2, y - fill - 1.7, 0]) cube([4.4, 2*fill + 3.4, lid_thickness]);
    }
    seam_grooves(lid = true);
    // the filled strips and closed notches must not close a lid connector hole
    per_cube() conn_slots_lid_only();
    for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), 0]) {
      mag_lid_cut(m_list(i, j, -1, "corner"), m_list(i, j, -1, "corner"));
      for (k = ["x", "y"]) edge_lid_cut(k, m_list(i, j, -1, k));
    }
    // clip walls facing a seam
    for (x = seams_x) translate([x - mid, -(BY/2 - S/2 + plug_o - plug_wall) - eps, lid_thickness]) cube([2*mid, BY - S + 2*(plug_o - plug_wall) + 2*eps, plug_height + 1]);
    for (y = seams_y) translate([-(BX/2 - S/2 + plug_o - plug_wall) - eps, y - mid, lid_thickness]) cube([BX - S + 2*(plug_o - plug_wall) + 2*eps, 2*mid, plug_height + 1]);
  }
}
module conn_slots_lid_only() { f = conn_faces[5]; if (f[1]) at_face(f) conn_slot_local(face_wall(f[0]), face_extra(f[0])); }

module grid_caps(dz = 0) {
  for (i = [0:NX-1], j = [0:NY-1]) translate([cx(i), cy(j), dz]) {
    mag_caps_placed(m_list(i, j, 1, "corner"));
    for (k = ["x", "y"], c = m_list(i, j, 1, k)) mag_at(c) edge_frame(k) translate([0, -mag_d, 0]) mag_caps_placed([[1, 1, 1]]);
  }
}
module grid_assembly(dz = 0) {
  for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) grid_slot(k);
  translate([0, 0, -dz]) color(slots[lid_slot][1]) render(convexity = 10) grid_lid();
  color("#e8e8e8") grid_caps(dz * 0.4);
}
module place_grid_shell() translate([0, 0, S]) rotate([180, 0, 0]) children();
module place_grid_lid() translate([0, -(BY + 8), 0]) children();

if (part == "assembled") grid_assembly(0);
else if (part == "exploded") grid_assembly(S * 0.9);
else if (part == "section") difference() { grid_assembly(0); translate([-2*BX, -S/2 + 6.85 - 4*BY, -1]) cube([4*BX, 4*BY, S + 2]); }
else if (part == "plate") {
  place_grid_shell() for (k = [0:len(slots)-1]) color(slots[k][1]) render(convexity = 10) grid_slot(k);
  place_grid_lid() color(slots[lid_slot][1]) render(convexity = 10) grid_lid();
  for (k = [0:1:n_top - 1]) translate([BX/2 + 6 + (k % 4) * (mag_cap_w + 2), -BY/2 + floor(k / 4) * (mag_cap_w + 2), 0]) color("#e8e8e8") mag_cap();
}
else if (part == "lid") place_grid_lid() render(convexity = 10) grid_lid();
else if (part == "magnet_cap") mag_cap();
else for (k = [1:4]) if (part == str("shell_color_", k) && k <= len(slots)) place_grid_shell() render(convexity = 10) grid_slot(k - 1);
