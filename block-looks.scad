// Sagan's Blocks: BLOCK LOOKS: the file to edit when you want blocks to look different. Every file of the set follows it.
// It draws nothing by itself; open base-cube.scad to see the result.
// Sizes, magnets, snow and trail colors are in settings.scad.
//
// License: CC BY-NC-SA 4.0 for the files; physical prints may be sold (see PRINTS.md).

/* [Hidden] */
// Colors used by more than one piece. Change one here and every block that uses it changes. They are only for the picture:
// the printer uses the filaments you load.
color_teal = "#1fa7a0";
color_sand = "#ead9ae";
color_slate = "#5b7c99";
color_pink = "#ff5fa2";
color_indigo = "#3a2f7d";
color_white = "#f4f4f0";
color_lime = "#a8e23c";
color_navy = "#1e2f55";
color_olive = "#8a8f3c";
color_cream = "#fff0c9";
color_mint = "#8fe3c0";
color_coral = "#ff7759";
color_peach = "#f7b98b";
color_drift = "#9aa7ad";
color_magenta = "#c4309b";
color_tan = "#c9a27a";
color_honey = "#dba65a";
color_ice = "#a9dcf5";
color_blue = "#2f6fd6";
color_soil = "#7b5a41";
color_green = "#5d9b3a";
color_gray = "#7f7f7f";
color_orange = "#e8641b";
color_charcoal = "#33302f";
color_yellow = "#f6c328";
color_maroon = "#6e2430";
color_amber = "#eda93a";
color_jade = "#1f9a8a";
color_ochre = "#c9a227";
color_brown = "#70492b";
color_wheat = "#cda06a";
color_azure = "#2f7fd0";
color_dune = "#dcc48c";
color_rust = "#b8602f";
color_black = "#1d1b22";
color_purple = "#7d4bb5";
color_oak = "#b8864e";
color_leaf = "#4f8f3c";

// One line per block:
//   colors:  one for each filament of the block, a name from the list above or your own, such as "#ff8800"
//   detail:  "color" = the colors in their own filaments, "carved" = the whole block in one filament with the pattern as grooves,
//            "default" = whatever color_detail in settings.scad says
//   texture: "own", "none" for smooth faces, or the name of any block in this list to borrow its texture
block_looks = [
// block                colors                                          detail      texture
  ["shoreline",         [color_teal, color_sand],                       "default",  "own"],
  ["cobblestone",       [color_slate],                                  "default",  "own"],
  ["power_cell",        [color_signal],                                 "default",  "own"],
  ["plasma_pool",       [color_pink, color_indigo, color_white],        "default",  "own"],
  ["rift_stone",        [color_navy, color_lime],                       "default",  "own"],
  ["chevron_stone",     [color_olive],                                  "default",  "own"],
  ["seed_stone",        [color_olive, color_cream],                     "default",  "own"],
  ["lantern_tile",      [color_white, color_mint],                      "default",  "own"],
  ["fern_cap",          [color_coral, color_navy, color_cream],         "default",  "own"],
  ["scallop_cap",       [color_honey, color_indigo],                    "default",  "own"],
  ["driftwood",         [color_drift, color_peach],                     "default",  "own"],
  ["facet_rock",        [color_tan, color_magenta],                     "default",  "own"],
  ["ice_ledge",         [color_ice, color_slate],                       "default",  "own"],
  ["strata",            [color_cream, color_teal, color_coral],         "default",  "own"],
  ["star_glass",        [color_navy, color_white],                      "default",  "own"],
  ["button_cap",        [color_blue, color_cream],                      "default",  "own"],
  ["boards",            [color_honey],                                  "default",  "own"],
  ["grassy_dirt",       [color_green, color_soil],                      "default",  "own"],
  ["gray_cobblestone",  [color_gray],                                   "default",  "own"],
  ["dirt",              [color_soil],                                   "default",  "own"],
  ["molten_rock",       [color_orange, color_charcoal, color_yellow],   "default",  "own"],
  ["ember_crust",       [color_charcoal, color_orange],                 "default",  "own"],
  ["cinder_rock",       [color_maroon],                                 "default",  "own"],
  ["amber_ore",         [color_maroon, color_amber],                    "default",  "own"],
  ["glow_crystal",      [color_amber, color_white],                     "default",  "own"],
  ["moss_cinder",       [color_maroon, color_jade, color_orange],       "default",  "own"],
  ["lichen_cinder",     [color_maroon, color_ochre],                    "default",  "own"],
  ["log",               [color_brown, color_wheat],                     "default",  "own"],
  ["shard_ore",         [color_gray, color_azure],                      "default",  "own"],
  ["snowcap",           [color_brown, color_white],                     "default",  "own"],
  ["sandstone",         [color_dune, color_rust, color_white],          "default",  "own"],
  ["night_glass",       [color_black, color_purple],                    "default",  "own"],
  ["mushroom",          [color_trail, color_white],                     "default",  "own"],
  ["planks",            [color_oak],                                    "default",  "own"],
  ["leaves",            [color_leaf],                                   "default",  "own"],
  ["red_dust_block",    [color_trail],                                  "default",  "own"]
];
