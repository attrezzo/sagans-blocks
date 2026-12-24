# Sagan's Blocks

Sagan is a little 6-year-old boy who loves playing with blocks like these. This project is my Christmas present to him, and now it's yours too.

The blocks are inspired by Minecraft. The patterns are our own, not exact copies.

*NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.*

Printable 20 mm snap-lid cubes that stick together with magnets, plus animals, scenery, a battery-powered switch block, and a small rail wagon. Everything is parametric OpenSCAD, and ready-to-print STL and 3MF files are in [`stl/`](stl).

**[See every piece](BLOCKS.md)**, with a picture, its name in the menus, the file to open and the parts to export.

![The block patterns](pictures/blocks.png)

**Eleven animals** go with the blocks: a pig, sheep, cat and cow (`animals.scad`), a horse (`horse.scad`), a wolf and a dog (`wolf-dog.scad`), a chicken, frog and lizard (`small-animals.scad`), and an axolotl (`axolotl.scad`). Ready-to-print files are in [`stl/animals/`](stl/animals).

![Animals](pictures/animals.png)

> [!WARNING]
> **Small magnets are dangerous if swallowed.** Two or more can pinch the gut and cause life-threatening injuries. These cubes hold loose magnets behind thin printed walls, glued caps and lids, and a dropped or badly printed cube can let them out. The lids only snap on, so glue them shut. Keep the cubes away from toddlers and from anyone who still puts things in their mouth, and have an adult watch when older kids play. Check the cubes often, and throw away any that are cracked, but find every magnet first: a plain cube holds eight. If you think someone swallowed a magnet, get emergency medical care right away.
>
> **Small parts are a choking hazard. Not for children under three.** The frog, lizard, axolotl, chicken and loose animal legs are small enough to swallow or choke on, even where they hold no magnet. So are the caps, covers, keys and the switch handle, so glue them on. The other animals hold magnets, so the magnet warning covers them too. The door and window hold two magnets in each corner behind a small cap: glue the cap on all four edges, then push on it to check that it holds.
>
> This is a hobby design. It has not been tested against any toy safety standard. If you sell or give away prints, meeting the rules where you live is up to you.

## Status

This is a first release. An earlier version of the basic cube, with its snap lid and corner magnets, has been printed and put together. The new patterns, the animals and most of the other pieces have only been checked on the computer, so print one before you print twenty.

## Made with AI

This project makes extensive use of [Claude Code](https://claude.com/claude-code) and AI, including for the OpenSCAD code, the block patterns and this README.

## What to buy

Plain cubes need only 3 x 2 mm magnets and super glue. [BUILD-LIST.md](BUILD-LIST.md) has every part, where to get it, how many each piece takes, and how to wire the 3-pin connectors.

## Print your first cube

1. Pick a block in `stl/blocks/`, for example `shoreline`.
2. For a block with several colors, open its `.3mf` in Bambu Studio or OrcaSlicer and set each filament number to your color (`color_1` is filament 1). Add filaments until you have as many as the block has colors. If Bambu Studio says the file isn't from Bambu Lab and loads only the shape and colors, that's fine. In another slicer, load all of its `color_N` STL files together, as one object with several parts, and give each part a filament.
3. Print the `lid` separately in one color. Print one `stl/magnet_cap.stl` for each top corner that gets a magnet. The sets with snow or a yellow track have no lid file of their own: use the lid of the plain block, such as `dirt_lid.stl` for `dirt_snow_top`.
4. Use 0.2 mm layers and PLA. The files are already turned the right way up, and the blocks and scenery need no supports.
5. Drop a 3 x 2 mm magnet into each top corner chamber and glue a cap over it. Put a magnet in each bottom corner chamber, then snap the lid on with super glue all round its edge, corners included. Over each magnet the lid is only a thin skin, and the glue is what lets it take a footstep. Check the magnets, and any connector wiring, before you snap it on, because it won't come off again. (For a test lid you can reopen, set `pry_notch = true` in `settings.scad` and export the shell and lid.) **Don't skip the glue:** the lid is all that keeps the bottom magnets in. With `two_lids`, glue both lids.

The animals print with supports off. Use a brim for the wolf, the dog, the chicken and the legs. Glue on every lid, plate and magnet cover, including those where the front and rear halves meet: they are all that keeps the magnets in. The same goes for the `cover` under each scenery piece.

The panels, the clover block and the wagon print differently. Their notes are at the top of each `.scad` file.

The magnets in the cubes stay loose on purpose. They turn to grab the magnet in the next cube. Only the door, the window, the wolf and the dog have fixed magnets, which have to go in the right way round.

## Door and window: fixed magnets

The magnets in the fences and the cubes turn freely and line themselves up. The ones in the door and the window don't turn, so they must go in the right way round. Each corner pocket takes two 3 x 2 mm magnets, one on top of the
other: 8 for a door or a window.

![Which way the magnets go](pictures/panel-magnets.png)

1. Stack all your magnets into one rod and put a dot on the same end of every magnet. Use the same rod for every door and window you make.
2. In a pocket with a **+** on its floor, both dots face you. In a pocket without a +, both dots face away from you.
3. Before gluing, hold it against a finished door or window. It has to snap on. If it pushes away, a magnet is the wrong way round.
4. Take the magnets out one pocket at a time, put a drop of super glue in and put them back the same way round. Then glue one `cap` over each pocket, on all four edges, then push on it to check that it holds.

Placed like this, two of them attract in one line or stacked, also when one is turned around or upside down. At a right angle, or with a window on its side, they push apart: put a cube in the corner. In the fences, drop one loose magnet into each chamber and glue a `fence_cap` over it. The loose magnets in cubes and
fences fit themselves to them.

**The wolf and the dog have fixed magnets too,** two in each half. Dot the same end of every magnet, as above. Look at the joint of a half with
its back up: in the right pocket (with a **+**) the dot faces you, in the left pocket it faces away, the same for front and rear.
Finish the front half first: put a drop of super glue under each magnet, glue the joint plate over them and let it dry. Then put the rear magnets in without glue,
pinch the plate on and hold the front against it, both backs up: it has to pull. If it does, glue the rear too. Never hold two halves together without their plates: the magnets jump out.

![Which way the magnets go in the wolf and the dog](pictures/wolf-dog-magnets.png)

## Make your own

Open any `.scad` file in OpenSCAD (2025 or newer) and use the Customizer. Keep all the files in one folder, because they include each other. A change in `settings.scad` or `base-cube.scad` reaches every block built on it.

| File | What it makes |
|---|---|
| `settings.scad` | Shared sizes: cube, walls, snap fit, magnets, connectors, print settings, colors |
| `block-looks.scad` | Change how a block looks: colors, detail and texture, one line per block |
| `patterns.scad` | The block patterns. You don't need to edit it |
| `base-cube.scad` | One cube, with optional connectors, red dust trail, snow on top (`snow_top`) and a second lid (`two_lids`). `strata` can have snow or a trail, not both |
| `grid.scad` | Several cubes printed as one piece, 3 x 3 or 4 x 4 for example |
| `battery-case.scad` | A 4 x 3 power block for a USB-C battery pack, with a toggle switch on top (or a lamp, or square versions of both, with `power_top`) |
| `switch-parts.scad` | The toggle switch cut-out, housing plate and handle that the battery case uses. Draws nothing by itself |
| `scenery.scad` | Pieces that stand on, hang from or clip to a cube, such as trees, crystals, steps, a lantern and a ladder |
| `panels.scad` | A door on a printed hinge, a window, a fence and a fence corner, with magnets in their frames and posts |
| `clover-block.scad` | A light cube with clovers or leaves pressed in (`block`), printed with infill and glued together from two faces and a middle |
| `animals.scad` | Pig, sheep, cat and cow, two blocks long, with magnets between front and rear |
| `horse.scad` | Horse, and the legs that the horse and the cow share |
| `wolf-dog.scad` | Wolf and dog, each a front and a rear half |
| `small-animals.scad` | Frog, lizard and chicken in one piece, no magnets |
| `axolotl.scad` | Axolotl in one piece, no magnets |
| `animal-settings.scad` | Leg size and relief depth for the animals. Draws nothing by itself |
| `animal-patterns.scad`, `horse-patterns.scad` | The surface maps of the animals. The animal files include them |
| `cargo-tub.scad` | A rail wagon body, with planks or metal plates (`style`), for a small Z-scale power chassis |
| `track-ramp.scad` | A ramp that guides the wagon onto the rails |

To use a different magnet, set `magnet_diameter` and `magnet_thickness` in `settings.scad`. To print every block in one filament, set `color_detail` to `"carved"`, which turns the color patterns into grooves.

To write every STL and 3MF again, run `bash export.sh`. The 3MF files need Python 3. Set `OPENSCAD` to the program's path if it is not found.

## Export a block in several colors

**Don't use OpenSCAD's own 3MF export for a block with several colors.** It joins the colors into one mesh with painted surfaces. Bambu Studio then has to guess how deep each color goes, and the block prints wrong. OpenSCAD writes that file itself, so nothing in the block files can change it.

**If you didn't change the block,** use the ready-made `.3mf` files in `stl/`. In those, every color is a separate body with its own filament number.

**If you changed the block on Windows,** save the `.scad` file with your picks in it, then drag it onto `Export block for slicer.bat`. It needs only OpenSCAD. The new folder `export/`, then the file's name, holds the `.3mf` and the single-color parts, such as the lid. If it doesn't work for you, use one of the ways below.

**If you changed the block on Linux or macOS,** or prefer the command line, make the 3MF with the script in `tools/`. It needs [Python 3](https://www.python.org/downloads/) and nothing else.

1. In the Customizer, set `part` to `shell_color_1`, render with F6, and export an STL named `my_block_color_1.stl` into this folder. Do the same for `shell_color_2` and every other color the block has. The number at the end of the name becomes the filament number. With `two_lids`, make a second 3MF the same way from the `top_lid_color` parts.
2. Open a terminal in this folder and list all the color files after the name of the new 3MF:

   ```
   python3 tools/make-3mf.py my_block.3mf my_block_color_1.stl my_block_color_2.stl
   ```

   On Windows, type `python` instead of `python3`.
3. Open `my_block.3mf` in Bambu Studio or OrcaSlicer and set each filament number to your color. Export and print the `lid` separately.

**By hand,** load all the color STL files into the slicer at once. When it asks, choose to load them as one object with several parts, then give each part its filament.

## More pictures

![Grids, battery case with switch, and wagon](pictures/machines.png)

![Scenery](pictures/scenery.png)

![Blocks with snow on top](pictures/snow.png)

![Blocks with a red dust trail](pictures/red-dust-trail.png)

## Before you print the battery case or wagon

Both were measured on one specific battery pack and one specific chassis. Measure yours and change the numbers first. **Don't stand on the battery case:** its top is a thin plate right over the lithium pack. Its lid stays unglued so you can reach the pack, so the case has magnets only at the top, behind glued caps. Follow the battery maker's safety advice, and never charge a pack unattended. Glue the switch's housing plate to the top, the handle onto the lever, the slider onto the pack's knob, and the lamp into its hole. The wagon prints rim down, so flip it if your slicer shows it rim up. It needs supports inside.

**The wagon's chassis cut-out is rough.** It comes from an early 3D scan (`chassis_cut.stl`), so expect to trim or sand it to fit. A cleaner one will replace it after a better scan.

## License

**The files stay free. The prints can be sold.**

- **Files** (the .scad code, STLs and pictures): [Creative Commons Attribution-NonCommercial-ShareAlike 4.0](LICENSE). Use, change and share them for free, with credit to Sagan's Blocks and under the same license. They can't be sold or become part of a commercial library.
- **Prints:** you may sell physical objects you make from the files. See [PRINTS.md](PRINTS.md).
