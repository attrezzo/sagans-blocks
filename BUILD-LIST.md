# Build list

Everything you need besides the printed parts. Plain cubes, grids, scenery and panels need only magnets and glue.

## Parts to buy

| Part | Where | Used in | Notes |
|---|---|---|---|
| Neodymium magnets, 3 mm diameter x 2 mm | [Amazon](https://www.amazon.com/dp/B0F13MN2SC) | almost every piece | Choose the 3 x 2 mm size. For another size, change `magnet_diameter` and `magnet_thickness` in `settings.scad`. |
| Magnetic connector, 3 contacts, male and female half | [Adafruit 5360](https://www.adafruit.com/product/5360) | cubes with connector holes, battery case | The holes are made for a 15 x 4 x 3 mm housing; measure yours before printing. One half per hole, pushed in from the inside and held with a dot of CA glue. |
| Small LED with a built-in resistor, such as an LED sequin | [Adafruit 1755](https://www.adafruit.com/product/1755) (red), [other colors](https://www.adafruit.com/category/263) | cubes that light up | Any color works. It must be small and include a resistor. Sits inside the cube behind a translucent signal color. |
| USB-C battery pack with a slide switch, about 60 x 40 x 16 mm | [Amazon](https://www.amazon.com/dp/B0HNH4B9Y6) | battery case | The case was measured on this pack. Another pack needs other openings. |
| Mini toggle switch, 3 pins, ON/ON (MTS-102), with nut | [Amazon](https://www.amazon.com/dp/B0799HC3VY) | battery case | A second switch besides the one on the pack. It must be ON/ON: "off" moves power from the "On" pin to the "Bypass" pin instead of cutting it. 6 mm threaded bushing, body 13.2 x 7.9 x 9.5 mm. |
| Z-scale power chassis | [Amazon](https://www.amazon.com/dp/B076CRSCZW) | cargo tub | The tub's rough cut-out was scanned from this chassis. |
| Z-scale track | [Amazon](https://www.amazon.com/dp/B006R0MEOW) | cargo tub, track ramp | |
| Z-scale feeder cable | [Amazon](https://www.amazon.com/dp/B01NBCZS7X) | track | Brings power to the rails. |
| Thin hook-up wire (red, black, blue) and solder | any | wired cubes, battery case | Connector pins in order: red + "On", black - GND, blue + Bypass. |
| CA (super) glue | any | lids, magnet caps and covers, connectors, panels, clover and leaves block | |

Shops change their listings, so check the size and type before you order.

## How many per piece

| Piece | Magnets | Printed caps | Also |
|---|---|---|---|
| Cube without connectors | 8 | 4 | |
| Cube with two lids, no connectors | 8 | 0 | |
| Cube with connectors | fewer: a corner beside a connector hole has no magnet, and all six holes leave none | one per top magnet | one connector half per hole |
| Grid 3 x 3 | 40 | 20 | |
| Grid 4 x 4 | 56 | 28 | |
| Battery case | 18 | 18 | 1 battery pack, 1 toggle switch with nut, 1 female connector half |
| Door or window | 8 | 4 (`door_window_cap`) | |
| Fence | 4 | 4 (`fence_cap`) | |
| Fence corner | 6 | 6 (`fence_cap`) | |
| Clover or leaves block | 8 | 0 | |
| Each scenery piece | 4 | 0 | 1 glued `cover` |
| Pig, sheep or cat | 8 | 0 | 2 printed keys; the lids close over the magnets |
| Cow | 16 | 0 | 2 keys, 4 `magnet_cover` from `animals.scad`, 4 legs with a `magnet_cover` each from `horse.scad` |
| Horse | 16 | 6 | 4 legs with a `magnet_cover` each |
| Wolf or dog | 4 | 0 | 2 glued `plate`; the magnets are fixed |
| Chicken, frog, lizard or axolotl | 0 | 0 | |

The magnets stay loose in their chambers, except in the door, the window, the wolf and the dog: there they are fixed, and [README.md](README.md#door-and-window-fixed-magnets) shows which way they go. **Glue every lid, cap and cover that closes a magnet chamber**, all round its edge, corners included: on a cube the
snap lid is all that keeps the bottom magnets in. With `two_lids`, glue both lids. The battery case lid stays unglued so the pack can come out, so that block has magnets at the top only (`magnet_bottom = false`).

These counts are for 3 x 2 mm magnets. For cubes, grids and the battery case OpenSCAD prints the exact numbers for your settings in its console.

## Wiring

The three pins of every magnetic connector, in order:

| Pin | Wire | Meaning |
|---|---|---|
| 1 | red | + "On": lights the red dust trail and runs everything that is on |
| 2 | black | - GND |
| 3 | blue | + Bypass: tells some devices that the signal is "off", for example a servo that has to move back |

Ground is always the middle pin. This prevents accidental shorts.

The toggle switch on the battery case comes after the pack's own switch. It is an ON/ON type: one position puts power on the red pin,
the other on the blue pin. Both lines leave through the same connector.

## Filament

PLA, 0.4 mm nozzle, 0.2 mm layers. A block uses 1 to 3 colors, one more with a red dust trail.

## Safety

Small magnets are dangerous if swallowed. Glue every lid, cap, cover and plate well, and check the pieces now and then. Throw out any that crack, but find every magnet first: a plain cube holds eight.
The battery case holds a lithium pack: stop using it if the case or the pack is damaged.
