# Block guide

Every piece of the set, with the file to open, what to pick and what to export. The names are the ones in the files' menus.

## How to configure and export a piece

1. Keep all files of this folder together. Open the file from the "Open" column in OpenSCAD (2025 or newer).
2. Show the Customizer panel: in the Window menu, make sure Customizer is not hidden.
3. Set what the "Pick" column says. The panel shows spaces instead of underscores: `red_dust_trail` is listed as "red dust trail".
4. Set `part` to the first name in the "Export" column, press F6 to render, then F7 to save the STL. Repeat for each name in the column.
5. In the slicer, open the piece's `.3mf` from `stl/` (`export.sh` makes it): every color is its own body with its own filament number, `color_1` = filament 1. Or load all `color` STL files of one piece together as one object with several parts, and give each its own filament. Print the other parts separately. Don't use the colored 3MF that OpenSCAD can export: it only stores colors on the surface, so the slicer guesses how deep they go and gets the layers above the first one wrong.

On Windows there is a shorter way for steps 4 and 5: save the `.scad` file with your picks in it, then drag it onto `Export block for slicer.bat`. The `.3mf` and the other parts land in `export/`.

`bash export.sh` does all of this for every piece and writes the files to `stl/`. Colors, magnet size and fit for the whole set are in `settings.scad`. To change the colors, detail or texture of one block, edit its line in `block-looks.scad`.

## Blocks

`base-cube.scad` opens with a connector hole in each of its four sides. For a plain cube like these, also set `side_2_north`, `side_3_east`,
`side_4_south` and `side_5_west` to `none`. A plain cube needs four magnet caps.

**Glue the lid.** Drop the bottom magnets in, snap the lid on and glue it shut with super glue all round its edge, corners included: over each magnet the lid is a thin skin. The lid is all that keeps the bottom magnets in.
With `two_lids`, glue both lids. This goes for the grids too. Only the battery case keeps an unglued lid, so the pack can come out: check that its lid sits tight.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/shoreline.png" width="170" alt="shoreline"> | **shoreline** | `base-cube.scad` | `block = "shoreline"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/cobblestone.png" width="170" alt="cobblestone"> | **cobblestone** | `base-cube.scad` | `block = "cobblestone"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/power_cell.png" width="170" alt="power_cell"> | **power_cell** | `base-cube.scad` | `block = "power_cell"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/plasma_pool.png" width="170" alt="plasma_pool"> | **plasma_pool** | `base-cube.scad` | `block = "plasma_pool"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/rift_stone.png" width="170" alt="rift_stone"> | **rift_stone** | `base-cube.scad` | `block = "rift_stone"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/chevron_stone.png" width="170" alt="chevron_stone"> | **chevron_stone** | `base-cube.scad` | `block = "chevron_stone"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/seed_stone.png" width="170" alt="seed_stone"> | **seed_stone** | `base-cube.scad` | `block = "seed_stone"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/lantern_tile.png" width="170" alt="lantern_tile"> | **lantern_tile** | `base-cube.scad` | `block = "lantern_tile"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/fern_cap.png" width="170" alt="fern_cap"> | **fern_cap** | `base-cube.scad` | `block = "fern_cap"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/scallop_cap.png" width="170" alt="scallop_cap"> | **scallop_cap** | `base-cube.scad` | `block = "scallop_cap"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/driftwood.png" width="170" alt="driftwood"> | **driftwood** | `base-cube.scad` | `block = "driftwood"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/facet_rock.png" width="170" alt="facet_rock"> | **facet_rock** | `base-cube.scad` | `block = "facet_rock"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/ice_ledge.png" width="170" alt="ice_ledge"> | **ice_ledge** | `base-cube.scad` | `block = "ice_ledge"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/strata.png" width="170" alt="strata"> | **strata** | `base-cube.scad` | `block = "strata"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/star_glass.png" width="170" alt="star_glass"> | **star_glass** | `base-cube.scad` | `block = "star_glass"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/button_cap.png" width="170" alt="button_cap"> | **button_cap** | `base-cube.scad` | `block = "button_cap"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/boards.png" width="170" alt="boards"> | **boards** | `base-cube.scad` | `block = "boards"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/grassy_dirt.png" width="170" alt="grassy_dirt"> | **grassy_dirt** | `base-cube.scad` | `block = "grassy_dirt"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/gray_cobblestone.png" width="170" alt="gray_cobblestone"> | **gray_cobblestone** | `base-cube.scad` | `block = "gray_cobblestone"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/dirt.png" width="170" alt="dirt"> | **dirt** | `base-cube.scad` | `block = "dirt"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/molten_rock.png" width="170" alt="molten_rock"> | **molten_rock** | `base-cube.scad` | `block = "molten_rock"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/ember_crust.png" width="170" alt="ember_crust"> | **ember_crust** | `base-cube.scad` | `block = "ember_crust"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/cinder_rock.png" width="170" alt="cinder_rock"> | **cinder_rock** | `base-cube.scad` | `block = "cinder_rock"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/amber_ore.png" width="170" alt="amber_ore"> | **amber_ore** | `base-cube.scad` | `block = "amber_ore"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/glow_crystal.png" width="170" alt="glow_crystal"> | **glow_crystal** | `base-cube.scad` | `block = "glow_crystal"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/moss_cinder.png" width="170" alt="moss_cinder"> | **moss_cinder** | `base-cube.scad` | `block = "moss_cinder"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/lichen_cinder.png" width="170" alt="lichen_cinder"> | **lichen_cinder** | `base-cube.scad` | `block = "lichen_cinder"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/log.png" width="170" alt="log"> | **log** | `base-cube.scad` | `block = "log"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/shard_ore.png" width="170" alt="shard_ore"> | **shard_ore** | `base-cube.scad` | `block = "shard_ore"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/snowcap.png" width="170" alt="snowcap"> | **snowcap** | `base-cube.scad` | `block = "snowcap"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/sandstone.png" width="170" alt="sandstone"> | **sandstone** | `base-cube.scad` | `block = "sandstone"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` |
| <img src="pictures/each/night_glass.png" width="170" alt="night_glass"> | **night_glass** | `base-cube.scad` | `block = "night_glass"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/mushroom.png" width="170" alt="mushroom"> | **mushroom** | `base-cube.scad` | `block = "mushroom"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` |
| <img src="pictures/each/planks.png" width="170" alt="planks"> | **planks** | `base-cube.scad` | `block = "planks"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/red_dust_block.png" width="170" alt="red_dust_block"> | **red_dust_block** | `base-cube.scad` | `block = "red_dust_block"` | `shell_color_1`, `lid`, `magnet_cap` |
| <img src="pictures/each/p_clover.png" width="170" alt="clover block"> | **clover block** | `clover-block.scad` | `block = "clover"` | `face`, `middle` (print two faces and one middle) |
| <img src="pictures/each/p_leaves.png" width="170" alt="leaves block"> | **leaves block** | `clover-block.scad` | `block = "leaves"` | `face`, `middle` (print two faces and one middle) |

## Cube options

These work with every block above. The yellow track and connector pictures use `shoreline`, the last one uses `plasma_pool` taken apart (`part = exploded`).
A block without a third color has no `shell_color_3` or `top_lid_color_3`.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/cube_trail.png" width="170" alt="red dust trail"> | **red dust trail** | `base-cube.scad` | `block = "grassy_dirt"`<br>`red_dust_trail = true` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap`. Works with every `block` (on `mushroom` and `red_dust_block`, which are red themselves, it shows as relief in the same filament); [this picture](pictures/red-dust-trail.png) shows them all. Set `trail_to_side_2` to `trail_to_side_5` for the sides it leads to. The trail is the last color. |
| <img src="pictures/each/grassy_dirt_connectors_trail.png" width="170" alt="connector holes and red dust trail"> | **connector holes and red dust trail** | `base-cube.scad` | `block = "grassy_dirt"`<br>`red_dust_trail = true` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap` (1 cap). With all four holes the cube holds only 2 magnets. The file opens with a hole in each of the four sides; set the ones you do not need to `none`. Leave `side_1_top` at `none`: a hole in the top cuts the middle out of the trail. |
| <img src="pictures/each/gray_cobblestone_connectors_trail.png" width="170" alt="connector holes and red dust trail"> | **connector holes and red dust trail** | `base-cube.scad` | `block = "gray_cobblestone"`<br>`red_dust_trail = true` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` (1 cap). As above, on the gray stone. |
| <img src="pictures/each/cube_trace.png" width="170" alt="yellow track"> | **yellow track** | `base-cube.scad` | `red_dust_trail = true`<br>`trail_look = "yellow_track"`<br>`trail_to_side_3 = true` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap`. Straight tracks in place of the red dust. |
| <img src="pictures/each/snow_dirt.png" width="170" alt="snow top"> | **snow top** | `base-cube.scad` | `snow_top = true`<br>`block = "dirt"` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap`. Works with any `block` (`strata` can have snow or a trail, not both); [this picture](pictures/snow.png) shows them all. If the block already has white, it needs no extra filament. |
| <img src="pictures/each/cube_connectors.png" width="170" alt="connector holes"> | **connector holes** | `base-cube.scad` | `side_1_top = "male"`<br>`side_2_north = "male"`<br>`side_3_east = "male"`<br>`side_4_south = "female"`<br>`side_5_west = "female"`<br>`lid_connector = "female"` | `shell_color_1`, `shell_color_2`, `lid`. Use only the holes you need; set the others to `none`. |
| <img src="pictures/each/two_lids.png" width="170" alt="two lids"> | **two lids** | `base-cube.scad` | `two_lids = true` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `top_lid_color_1`, `top_lid_color_2`, `top_lid_color_3`. For a top in one color use `top_lid`. No magnet caps. |

## Grids and battery case

`block` picks the pattern here too.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/grid.png" width="170" alt="grid 3 x 3"> | **grid 3 x 3** | `grid.scad` | `cubes_x = 3`<br>`cubes_y = 3` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` (20 caps) |
| <img src="pictures/each/grid_4x4.png" width="170" alt="grid 4 x 4"> | **grid 4 x 4** | `grid.scad` | `cubes_x = 4`<br>`cubes_y = 4` | `shell_color_1`, `shell_color_2`, `lid`, `magnet_cap` (28 caps) |
| <img src="pictures/each/battery-case.png" width="170" alt="battery case with switch"> | **battery case with switch** | `battery-case.scad` | `power_top = "switch"` | `shell_color_1`, `shell_color_2`, `lid`, `base`, `handle`, `slider`, `magnet_cap` (18 caps) |
| <img src="pictures/each/battery_lamp.png" width="170" alt="battery case with lamp"> | **battery case with lamp** | `battery-case.scad` | `power_top = "lamp"` | `shell_color_1`, `shell_color_2`, `lid`, `lamp_color_1`, `lamp_color_2`, `slider`, `magnet_cap` (18 caps) |
| <img src="pictures/each/battery_square_switch.png" width="170" alt="battery case with square switch"> | **battery case with square switch** | `battery-case.scad` | `power_top = "square_switch"` | `shell_color_1`, `shell_color_2`, `lid`, `base`, `handle`, `slider`, `magnet_cap` (18 caps). Same switch and same hole, square plate and handle. |
| <img src="pictures/each/battery_square_lamp.png" width="170" alt="battery case with square lamp"> | **battery case with square lamp** | `battery-case.scad` | `power_top = "square_lamp"` | `shell_color_1`, `shell_color_2`, `lid`, `lamp_color_1`, `lamp_color_2`, `slider`, `magnet_cap` (18 caps) |

## Scenery

Each piece stands on a plate with four loose magnets. Turn the piece over, drop one magnet into each chamber, then glue the `cover` on with a few drops of super glue.
The wall ladder needs its own cover (pick it, then export `cover`); all others share the same one.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/s_cave_spires.png" width="170" alt="cave_spires"> | **cave_spires** | `scenery.scad` | `piece = "cave_spires"` | `color_1`, `cover` |
| <img src="pictures/each/s_hanging_spires.png" width="170" alt="hanging_spires"> | **hanging_spires** | `scenery.scad` | `piece = "hanging_spires"` | `color_1`, `cover`. Shown as printed; it hangs upside down in use. |
| <img src="pictures/each/s_frost_crystals.png" width="170" alt="frost_crystals"> | **frost_crystals** | `scenery.scad` | `piece = "frost_crystals"` | `color_1`, `color_2`, `cover` |
| <img src="pictures/each/s_geode.png" width="170" alt="geode"> | **geode** | `scenery.scad` | `piece = "geode"` | `color_1`, `color_2`, `cover` |
| <img src="pictures/each/s_snow_figure.png" width="170" alt="snow_figure"> | **snow_figure** | `scenery.scad` | `piece = "snow_figure"` | `color_1`, `color_2`, `color_3`, `cover` |
| <img src="pictures/each/s_snowy_fir.png" width="170" alt="snowy_fir"> | **snowy_fir** | `scenery.scad` | `piece = "snowy_fir"` | `color_1`, `color_2`, `cover` |
| <img src="pictures/each/s_lichen_stones.png" width="170" alt="lichen_stones"> | **lichen_stones** | `scenery.scad` | `piece = "lichen_stones"` | `color_1`, `color_2`, `cover` |
| <img src="pictures/each/s_flame_vent.png" width="170" alt="flame_vent"> | **flame_vent** | `scenery.scad` | `piece = "flame_vent"` | `color_1`, `color_2`, `color_3`, `cover` |
| <img src="pictures/each/s_block_steps.png" width="170" alt="block_steps"> | **block_steps** | `scenery.scad` | `piece = "block_steps"` | `color_1`, `cover` |
| <img src="pictures/each/s_roof_lantern.png" width="170" alt="roof_lantern"> | **roof_lantern** | `scenery.scad` | `piece = "roof_lantern"` | `color_1`, `color_2`, `cover` |
| <img src="pictures/each/s_wall_ladder.png" width="170" alt="wall_ladder"> | **wall_ladder** | `scenery.scad` | `piece = "wall_ladder"` | `color_1`, `cover`. Shown as printed; it goes upright on the side of a cube. |

## Door, window and fences

Door and window: two magnets go in each corner pocket, and they have to point the right way: [this drawing](pictures/panel-magnets.png) shows how. Fences: one loose magnet in each corner. Glue a cap over every pocket: `door_window_cap.stl` for doors and windows, the bigger `fence_cap.stl` for fences.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/p_swing_door.png" width="170" alt="swing_door"> | **swing_door** | `panels.scad` | `piece = "swing_door"` | `print`, `cap` (4 caps) |
| <img src="pictures/each/p_diamond_window.png" width="170" alt="diamond_window"> | **diamond_window** | `panels.scad` | `piece = "diamond_window"` | `print`, `cap` (4 caps). The panes are open. For a clear pane set `window_pane = true`, export `frame` and `pane` instead of `print`, and load both as one object. |
| <img src="pictures/each/p_cross_fence.png" width="170" alt="cross_fence"> | **cross_fence** | `panels.scad` | `piece = "cross_fence"` | `print`, `cap` (4 caps) |
| <img src="pictures/each/p_cross_corner.png" width="170" alt="cross_corner"> | **cross_corner** | `panels.scad` | `piece = "cross_corner"` | `corner_long`, `corner_short`, `cap` (6 caps) |

## Animals

Pig, sheep, cat, cow and horse are two blocks long. Their front and rear hold together with magnets, and so do the legs of the cow and the horse.
Wolf and dog are a front and a rear half with two fixed magnets each, which have to point the right way: [this drawing](pictures/wolf-dog-magnets.png) shows how. Frog, lizard, chicken and axolotl print in one piece and have no magnets.
Glue the lid at each joint shut (the snap-in lids of the horse too) once the magnets are in, and glue every magnet cover and joint plate. They are all that holds the magnets.

**These are not for children under three.** Frog, lizard, axolotl, chicken and the loose legs are small enough to swallow or choke on, and the other animals hold magnets, which are dangerous if swallowed.

Print them with supports off. Use a brim for the wolf, the dog, the chicken and the legs.

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/a_pig.png" width="170" alt="pig"> | **pig** | `animals.scad` | `block = "pig_front"`<br>`block = "pig_rear"` | `body_color_1`, `body_color_2`, `lid`, `key`. Export the colors and the lid once for each `block`. Two keys, 8 magnets. |
| <img src="pictures/each/a_sheep.png" width="170" alt="sheep"> | **sheep** | `animals.scad` | `block = "sheep_front"`<br>`block = "sheep_rear"` | `body_color_1`, `body_color_2`, `lid`, `key`. Export the colors and the lid once for each `block`. Two keys, 8 magnets. |
| <img src="pictures/each/a_cat.png" width="170" alt="cat"> | **cat** | `animals.scad` | `block = "cat_front"`<br>`block = "cat_rear"` | `body_color_1`, `body_color_2`, `body_color_3`, `body_color_4`, `lid`, `key`. Export the colors and the lid once for each `block`. Two keys, 8 magnets. |
| <img src="pictures/each/a_cow.png" width="170" alt="cow"> | **cow** | `animals.scad` | `block = "cow_front"`<br>`block = "cow_rear"` | `body_color_1`, `body_color_2`, `body_color_3`, `lid`, `key`, `magnet_cover`. Export the colors and the lid once for each `block`. Two keys, four covers. The four legs are the parts `leg_color_1`, `leg_color_2` and `magnet_cover` of `horse.scad`. 16 magnets. |
| <img src="pictures/each/a_horse.png" width="170" alt="horse"> | **horse** | `horse.scad` | `block = "horse_front"`<br>`block = "horse_rear"` | `shell_color_1`, `shell_color_2`, `shell_color_3`, `lid`, `magnet_cap`, `leg_color_1`, `leg_color_2`, `magnet_cover`. Export the shell and the lid once for each `block`. Six caps, four legs, four covers. 16 magnets. |
| <img src="pictures/each/a_wolf.png" width="170" alt="wolf"> | **wolf** | `wolf-dog.scad` | `animal = "wolf"` | `front_color_1`, `front_color_2`, `front_color_3`, `rear_color_1`, `plate`. Two plates and four magnets for each animal: each half gets two magnets and one plate, glued on all the way around. |
| <img src="pictures/each/a_dog.png" width="170" alt="dog"> | **dog** | `wolf-dog.scad` | `animal = "dog"` | `front_color_1`, `front_color_2`, `front_color_3`, `front_color_4`, `rear_color_1`, `rear_color_2`, `plate`. Two plates and four magnets for each animal: each half gets two magnets and one plate, glued on all the way around. |
| <img src="pictures/each/a_chicken.png" width="170" alt="chicken"> | **chicken** | `small-animals.scad` | `animal = "chicken"` | `color_1`, `color_2`, `color_3`, `color_4`. No magnets. About the size of one cube. |
| <img src="pictures/each/a_frog.png" width="170" alt="frog"> | **frog** | `small-animals.scad` | `animal = "frog"` | `color_1`, `color_2`. No magnets. Small enough to swallow. |
| <img src="pictures/each/a_lizard.png" width="170" alt="lizard"> | **lizard** | `small-animals.scad` | `animal = "lizard"` | `color_1`, `color_2`. No magnets. Small enough to swallow. |
| <img src="pictures/each/a_axolotl.png" width="170" alt="axolotl"> | **axolotl** | `axolotl.scad` | nothing to pick | `color_1`, `color_2`, `color_3`. No magnets. Small enough to swallow. `look` changes the color of the picture. |

## Wagon and ramp

| Picture | Name | Open | Pick | Export (`part`) |
|---|---|---|---|---|
| <img src="pictures/each/cargo-tub.png" width="170" alt="cargo tub, planks"> | **cargo tub, planks** | `cargo-tub.scad` | `style = "planks"` | `print` (rim on the bed; the picture shows `scene`, with rails and a cube) |
| <img src="pictures/each/tub_plates.png" width="170" alt="cargo tub, plates"> | **cargo tub, plates** | `cargo-tub.scad` | `style = "plates"` | `print` (rim on the bed) |
| <img src="pictures/each/track-ramp.png" width="170" alt="track ramp"> | **track ramp** | `track-ramp.scad` | nothing to pick | the file as it opens |
