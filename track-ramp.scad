// Sagan's Blocks: Track ramp: guides the cargo tub's chassis onto Z-scale rails.
//
// Frame: millimetres. Origin = tip of the lip, on the track centerline, at rail-top height. X = along the track. Z = up.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Track] */
// Rail height, tie top to rail top, along Z
rail_h = 1.7;        // [1:0.05:3]
// Rail width (head), along Y
rail_w = 0.75;       // [0.4:0.05:1.5]
// Inside distance between the rails, along Y
rail_id = 6.0;       // [5:0.05:8]
// Clearance round each rail in its slot (sides and top)
slot_clear = 0.2;    // [0:0.05:0.6]
/* [Lip] */
// Lip width at the tip, along Y (sits between the rails)
lip_w = 5.8;         // [3:0.1:5.9]
// Lip height at the very tip, along Z (from the tie top); the lip tapers down to this
lip_h = 0.3;         // [0.2:0.1:1.6]
// Lip length along X (narrow part with no walls)
lip_l = 5;           // [2:0.5:40]
/* [Rail section] */
// Length along X of the part with slots over the rails
rail_l = 2;          // [1:0.5:40]
/* [Guide walls] */
// How far the guide walls run on past the lip tip onto the track, along -X (0 = walls start at the alignment section)
guide_ext = 10;      // [0:0.5:30]
// Top of the guide walls on the track part, z above the rail top (the tub's underside rides 4.0 above the rail top)
guide_low = 3.4;     // [1:0.1:6]
// Wall height above the floor, along Z
wall_h = 5;          // [1:0.1:8]
// Inside width of the straight alignment section, along Y
align_id = 12.75;    // [8:0.05:20]
// Length of the straight alignment section along X
align_l = 30;        // [10:1:60]
// Inside width at the wide end of the funnel, along Y
funnel_id = 20;      // [12:0.5:40]
// Length of the funnel along X
funnel_l = 30;       // [10:1:60]
// Most the whole ramp may be across, along Y: the inside of the tub's fake wheels (21) less a clearance
tub_wheel_id = 21;  // [14:0.1:30]
// Clearance each side between the ramp's outside and the fake wheels
wheel_clear = 0.25;  // [0:0.05:1]
// Thinnest wall allowed at the funnel mouth
min_wall = 0.8;      // [0.4:0.1:2]
// Floor top above the rail top (alignment section and funnel), along Z
floor_t = 1.0;       // [0.6:0.1:3]
/* [View] */
// Show the position names on the model (preview only; never exported)
show_names = false;
/* [Hidden] */
$fn = 32;
eps = 0.01;

tie_z = -rail_h;                 // tie / roadbed top
tip_top = tie_z + lip_h;         // lip top at the tip
x_align = lip_l + rail_l;        // start of the alignment section
x_funnel = x_align + align_l;
x_end = x_funnel + funnel_l;
floor_top = floor_t;             // floor top over the rails (floor rests on the rail heads at z 0)
od = tub_wheel_id - 2 * wheel_clear;            // outside width everywhere (walls guide the fake wheels)
mouth_id = min(funnel_id, od - 2 * min_wall);   // funnel mouth, capped so the walls keep min_wall
out_w = od;
rail_y = rail_id / 2 + rail_w / 2;
x_land = x_align * (0 - tip_top) / (floor_top - tip_top);   // where the sloping floor crosses the rail top
function ramp_top(x) = tip_top + (floor_top - tip_top) * x / x_align;

NAMES = [
  ["TIP", [0, 0, tip_top], "tip of the lip, between the rails"],
  ["SLOT_L", [lip_l + rail_l / 2, -rail_y, tie_z + 0.5], "slot over the rail at y -3.375 (FRONT, -Y)"],
  ["SLOT_R", [lip_l + rail_l / 2, rail_y, tie_z + 0.5], "slot over the rail at y +3.375 (BACK, +Y)"],
  ["GUIDE_END", [-guide_ext, 0, floor_top + 2], "track end of the guide walls, past the lip tip"],
  ["ALIGN", [x_align + align_l / 2, 0, floor_top + 2], "middle of the alignment section, between the walls"],
  ["MOUTH", [x_end - 0.2, 0, floor_top + 2], "wide end of the funnel, between the walls"]
];
echo(NAMES = NAMES);
assert(lip_w < rail_id, "the lip is wider than the gap between the rails: lower lip_w");
assert(lip_h < rail_h, "the lip tip stands above the rail top: lower lip_h");
assert(od > align_id + 2 * min_wall, "the ramp is too narrow for the alignment walls: raise tub_wheel_id or lower align_id");
assert(funnel_id >= align_id, "the funnel must not be narrower than the alignment section: raise funnel_id");

// a thin cross-section slab at x, from z0 to z1, width w (centred on Y)
module slab(x, w, z0, z1) translate([x, -w / 2, z0]) cube([eps, w, max(z1 - z0, eps)]);

module ramp() {
  union() {
    // lip: between the rails, sloping up from the tip
    hull() { slab(0, lip_w, tie_z, tip_top); slab(lip_l, lip_w, tie_z, ramp_top(lip_l)); }
    // body: full width, standing on the ties all the way, sloping up from the lip to the floor, slots for the rails
    difference() {
      union() {
        hull() { slab(lip_l, out_w, tie_z, ramp_top(lip_l)); slab(x_align, out_w, tie_z, floor_top); }
        translate([x_align - eps, -out_w / 2, tie_z]) cube([align_l + funnel_l + eps, out_w, floor_top - tie_z]);
      }
      for (s = [-1, 1]) translate([lip_l - 1, s * rail_y - rail_w / 2 - slot_clear, tie_z - 1])
        cube([x_end - lip_l + 2, rail_w + 2 * slot_clear, 1 + rail_h + slot_clear]);
    }
    // guide walls run on past the lip tip: on the ties outside the rails, same inside width and top as the alignment walls
    // their tops slope down from the alignment walls to guide_low where the wheels land on the rails, then stay low
    if (guide_ext > 0) for (s = [-1, 1]) {
      w = (od - align_id) / 2;
      y0 = s > 0 ? align_id / 2 : -od / 2;
      hull() {
        translate([x_land, y0, tie_z]) cube([eps, w, guide_low - tie_z]);
        translate([x_align, y0, tie_z]) cube([eps, w, floor_top + wall_h - tie_z]);
      }
      translate([-guide_ext, y0, tie_z]) cube([guide_ext + x_land + eps, w, guide_low - tie_z]);
    }
    // walls: outside face flat at y +-od/2 (the fake wheels run along it); inside 12.75 apart, then opening to the mouth
    difference() {
      translate([x_align, -od / 2, floor_top - eps]) cube([align_l + funnel_l, od, wall_h + eps]);
      translate([x_align - 1, -align_id / 2, floor_top - 1]) cube([align_l + 1 + eps, align_id, wall_h + 2]);
      hull() {
        translate([x_funnel, -align_id / 2, floor_top - 1]) cube([eps, align_id, wall_h + 2]);
        translate([x_end, -mouth_id / 2, floor_top - 1]) cube([1, mouth_id, wall_h + 2]);
      }
    }
  }
}
ramp();

module name_tags() if (show_names && $preview) for (n = NAMES) translate(n[1]) {
  color("red") sphere(d = $vpd / 150, $fn = 12);
  color("black") rotate($vpr) translate([$vpd / 120, $vpd / 120, $vpd / 60])
    linear_extrude(0.01) text(n[0], size = $vpd / 60, font = "Liberation Sans:style=Bold");
}
name_tags();
