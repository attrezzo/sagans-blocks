#!/bin/bash
# Writes every printable part to stl/. Usage: bash export.sh   (set OPENSCAD to the program's path if it is not found)
cd "$(dirname "$0")" || exit 1
OPENSCAD=${OPENSCAD:-openscad}
"$OPENSCAD" --version >/dev/null 2>&1 || { echo "OpenSCAD not found. Set OPENSCAD to the program's path, for example: OPENSCAD=/path/to/openscad bash export.sh" >&2; exit 1; }
"$OPENSCAD" --help 2>&1 | grep -q -- "--backend" || { echo "This OpenSCAD is too old: export.sh needs 2025 or newer" >&2; exit 1; }
JOBS=${JOBS:-$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 4)}            # how many parts to write at the same time
[ -d stl ] && find stl -name "*.log" -delete
out() { while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do wait -n 2>/dev/null || wait; done; make_part "$@" & }
make_part() { # folder/name file settings...
  local o="stl/$1.stl" f="$2"; shift 2; mkdir -p "$(dirname "$o")"; rm -f "$o"
  local a=(); for d in "$@"; do a+=(-D "$d"); done
  "$OPENSCAD" --backend=Manifold --export-format=binstl -o "$o" "${a[@]}" "$f" 2>"$o.log"
  [ -s "$o" ] || rm -f "$o"          # filament slots that a piece does not use
  if grep "ERROR" "$o.log" | grep -qv "Current top level object is empty"; then echo "Could not make $o:" >&2; grep "ERROR" "$o.log" >&2; else rm -f "$o.log"; fi
}
none=('side_1_top="none"' 'side_2_north="none"' 'side_3_east="none"' 'side_4_south="none"' 'side_5_west="none"' 'lid_connector="none"')
all=('side_1_top="male"' 'lid_connector="female"')   # the four sides are open already
for b in shoreline cobblestone power_cell plasma_pool rift_stone chevron_stone seed_stone lantern_tile fern_cap scallop_cap driftwood facet_rock ice_ledge strata star_glass button_cap boards dirt grassy_dirt gray_cobblestone \
  molten_rock ember_crust cinder_rock amber_ore glow_crystal moss_cinder lichen_cinder log shard_ore snowcap sandstone night_glass mushroom planks red_dust_block; do
  for k in 1 2 3; do out "blocks/${b}_color_$k" base-cube.scad "block=\"$b\"" "part=\"shell_color_$k\"" "${none[@]}"; done
  out "blocks/${b}_lid" base-cube.scad "block=\"$b\"" 'part="lid"' "${none[@]}"
done
for k in 1 2 3; do out "blocks/shoreline_yellow_track_color_$k" base-cube.scad 'red_dust_trail=true' 'trail_look="yellow_track"' "part=\"shell_color_$k\"" "${none[@]}"; done
for p in shell_color_1 shell_color_2 lid; do out "blocks/shoreline_connectors_$p" base-cube.scad "part=\"$p\"" "${all[@]}"; done
for b in cobblestone dirt driftwood grassy_dirt gray_cobblestone; do
  for k in 1 2 3; do out "blocks/${b}_snow_top_color_$k" base-cube.scad snow_top=true "block=\"$b\"" "part=\"shell_color_$k\"" "${none[@]}"; done
done
for b in grassy_dirt gray_cobblestone dirt cobblestone; do   # connector holes in the four sides and the red dust trail; the top stays closed, so the trail is whole
  for p in shell_color_1 shell_color_2 shell_color_3 lid; do out "blocks/${b}_connectors_red_dust_trail_$p" base-cube.scad red_dust_trail=true "block=\"$b\"" "part=\"$p\""; done
done
out magnet_cap base-cube.scad 'part="magnet_cap"'
for p in shell_color_1 shell_color_2 lid top_lid; do out "blocks/shoreline_two_lids_$p" base-cube.scad two_lids=true "part=\"$p\"" "${none[@]}"; done
for p in shell_color_1 shell_color_2 shell_color_3 lid top_lid_color_1 top_lid_color_2 top_lid_color_3; do out "blocks/grassy_dirt_two_lids_connectors_red_dust_trail_$p" base-cube.scad two_lids=true red_dust_trail=true 'block="grassy_dirt"' "part=\"$p\""; done
for p in shell_color_1 shell_color_2 lid; do
  out "grid-3x3/$p" grid.scad "part=\"$p\""
  out "grid-4x4/$p" grid.scad "part=\"$p\"" cubes_x=4 cubes_y=4
done
for p in shell_color_1 shell_color_2 lid base handle slider; do out "battery-case/$p" battery-case.scad "part=\"$p\""; done
for p in shell_color_1 shell_color_2 lamp_color_1 lamp_color_2; do out "battery-case/lamp_instead_of_switch/$p" battery-case.scad 'power_top="lamp"' "part=\"$p\""; done
for p in base handle; do out "battery-case/square_switch_instead_of_switch/$p" battery-case.scad 'power_top="square_switch"' "part=\"$p\""; done
for p in shell_color_1 shell_color_2 lamp_color_1 lamp_color_2; do out "battery-case/square_lamp_instead_of_switch/$p" battery-case.scad 'power_top="square_lamp"' "part=\"$p\""; done
for s in cave_spires hanging_spires frost_crystals geode snow_figure snowy_fir lichen_stones flame_vent block_steps roof_lantern wall_ladder; do
  for k in 1 2 3 4; do out "scenery/${s}_color_$k" scenery.scad "piece=\"$s\"" "part=\"color_$k\""; done
  out "scenery/${s}_cover" scenery.scad "piece=\"$s\"" 'part="cover"'
done
out panels/diamond_window panels.scad 'piece="diamond_window"' 'part="print"'
out panels/swing_door panels.scad 'part="print"'
out panels/door_window_cap panels.scad 'part="cap"'
out panels/fence_cap panels.scad 'piece="cross_fence"' 'part="cap"'
out panels/cross_fence panels.scad 'piece="cross_fence"' 'part="print"'
for p in corner_long corner_short; do out "panels/$p" panels.scad 'piece="cross_corner"' "part=\"$p\""; done
for p in face middle; do out "clover-block/$p" clover-block.scad "part=\"$p\""; out "clover-block/leaves_$p" clover-block.scad 'block="leaves"' "part=\"$p\""; done
# animals: load all color files of one part together
a() { out "animals/$1" "$2" "${@:3}"; }
for n in pig sheep cat cow; do for h in front rear; do
  for p in body_color_1 body_color_2 body_color_3 body_color_4 lid; do a "$n/${n}_$h/$p" animals.scad "block=\"${n}_$h\"" "part=\"$p\""; done
done; done
for h in front rear; do for p in shell_color_1 shell_color_2 shell_color_3 lid; do a "horse/horse_$h/$p" horse.scad "block=\"horse_$h\"" "part=\"$p\""; done; done
for k in 1 2; do a "cow-and-horse-legs/leg_color_$k" horse.scad "part=\"leg_color_$k\""; done
a cow-and-horse-legs/leg_magnet_cover horse.scad 'part="magnet_cover"'
a small-parts/key animals.scad 'part="key"'
a small-parts/cow_magnet_cover animals.scad 'part="magnet_cover"'
for k in 1 2 3; do a "axolotl/axolotl_color_$k" axolotl.scad "part=\"color_$k\""; done
for n in frog lizard chicken; do for k in 1 2 3 4; do a "$n/${n}_color_$k" small-animals.scad "animal=\"$n\"" "part=\"color_$k\""; done; done
for n in wolf dog; do for p in front_color_1 front_color_2 front_color_3 front_color_4 rear_color_1 rear_color_2 plate; do a "$n/${n}_$p" wolf-dog.scad "animal=\"$n\"" "part=\"$p\""; done; done
out cart/cargo-tub cargo-tub.scad 'part="print"'
out cart/cargo-tub_plates cargo-tub.scad 'style="plates"' 'part="print"'
out cart/track-ramp track-ramp.scad
wait
[ -z "$(find stl -name '*.log')" ] || { echo "Some parts failed. The messages are in the .log files in stl/" >&2; find stl -name '*.3mf' -delete; exit 1; }
n=$(find stl -name '*.stl' | wc -l | tr -d " "); echo "$n files in stl/"
[ "$n" -ge 268 ] || { echo "Some parts are missing: expected 268 files" >&2; exit 1; }
# One 3MF per piece of several colors: one object with every color as its own body and filament (see tools/make-3mf.py)
if python3 --version >/dev/null 2>&1; then
  find stl -name '*.3mf' -delete
  find stl -name '*color_[1-4].stl' | sed 's/_*color_[1-4]\.stl$//' | sort | uniq -d | while read -r p; do
    python3 tools/make-3mf.py "$p.3mf" "$p"_color_[1-4].stl >/dev/null || echo "Could not write $p.3mf" >&2
  done
  echo "$(find stl -name '*.3mf' | wc -l | tr -d " ") pieces with several colors as .3mf"
else echo "Python 3 not found, so no .3mf files were written. The STL files are complete."; fi
