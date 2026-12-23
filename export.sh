#!/bin/bash
# Writes every printable part to stl/. Usage: bash export.sh   (set OPENSCAD to the program's path if it is not found)
cd "$(dirname "$0")" || exit 1
OPENSCAD=${OPENSCAD:-openscad}
JOBS=${JOBS:-$(nproc)}            # how many parts to write at the same time
out() { while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do wait -n; done; make_part "$@" & }
make_part() { # folder/name file settings...
  local o="stl/$1.stl" f="$2"; shift 2; mkdir -p "$(dirname "$o")"
  local a=(); for d in "$@"; do a+=(-D "$d"); done
  "$OPENSCAD" --backend=Manifold --export-format=binstl -o "$o" "${a[@]}" "$f" 2>/dev/null
  [ -s "$o" ] || rm -f "$o"          # filament slots that a piece does not use
}
none=('side_1_top="none"' 'side_2_north="none"' 'side_3_east="none"' 'side_4_south="none"' 'side_5_west="none"' 'lid_connector="none"')
for b in shoreline cobblestone power_cell plasma_pool rift_stone chevron_stone seed_stone lantern_tile fern_cap scallop_cap driftwood facet_rock ice_ledge strata star_glass button_cap boards dirt grassy_dirt gray_cobblestone; do
  for k in 1 2 3; do out "blocks/${b}_color_$k" base-cube.scad "block=\"$b\"" "part=\"shell_color_$k\"" "${none[@]}"; done
  out "blocks/${b}_lid" base-cube.scad "block=\"$b\"" 'part="lid"' "${none[@]}"
done
for k in 1 2 3; do out "blocks/shoreline_yellow_track_color_$k" base-cube.scad 'red_dust_trail=true' 'trail_look="yellow_track"' "part=\"shell_color_$k\"" "${none[@]}"; done
for p in shell_color_1 shell_color_2 lid; do out "blocks/shoreline_connectors_$p" base-cube.scad "part=\"$p\""; done
for b in cobblestone dirt driftwood grassy_dirt gray_cobblestone; do
  for k in 1 2 3; do out "blocks/${b}_snow_top_color_$k" base-cube.scad snow_top=true "block=\"$b\"" "part=\"shell_color_$k\"" "${none[@]}"; done
done
for b in grassy_dirt gray_cobblestone dirt cobblestone; do   # connector holes in every side and the red dust trail
  for p in shell_color_1 shell_color_2 shell_color_3 lid; do out "blocks/${b}_connectors_red_dust_trail_$p" base-cube.scad red_dust_trail=true "block=\"$b\"" "part=\"$p\""; done
done
out magnet_cap base-cube.scad 'part="magnet_cap"'
for p in shell_color_1 shell_color_2 lid top_lid; do out "blocks/shoreline_two_lids_$p" base-cube.scad two_lids=true "part=\"$p\"" "${none[@]}"; done
for p in shell_color_1 shell_color_2 lid; do
  out "grid-3x3/$p" grid.scad "part=\"$p\""
  out "grid-4x4/$p" grid.scad "part=\"$p\"" cubes_x=4 cubes_y=4
done
for p in shell_color_1 shell_color_2 lid base handle slider; do out "battery-case/$p" battery-case.scad "part=\"$p\""; done
for p in lamp_color_1 lamp_color_2; do out "battery-case/lamp_instead_of_switch/$p" battery-case.scad 'power_top="lamp"' "part=\"$p\""; done
for s in cave_spires hanging_spires frost_crystals geode snow_figure snowy_fir lichen_stones flame_vent round_steps roof_lantern wall_ladder; do
  for k in 1 2 3 4; do out "scenery/${s}_color_$k" scenery.scad "piece=\"$s\"" "part=\"color_$k\""; done
done
for p in frame pane; do out "panels/diamond_window_$p" panels.scad 'piece="diamond_window"' "part=\"$p\""; done
out panels/swing_door panels.scad 'part="print"'
out panels/cross_fence panels.scad 'piece="cross_fence"' 'part="print"'
for p in corner_long corner_short cap; do out "panels/$p" panels.scad 'piece="cross_corner"' "part=\"$p\""; done
for p in face middle; do out "clover-block/$p" clover-block.scad "part=\"$p\""; done
out cart/cargo-tub cargo-tub.scad
out cart/track-ramp track-ramp.scad
wait
echo "$(find stl -name '*.stl' | wc -l) files in stl/"
