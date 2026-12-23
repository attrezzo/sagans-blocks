# Build list

Everything you need besides the printed parts. Plain cubes, grids, scenery and panels need only magnets and glue.

## Parts to buy

| Part | Where | Used in | Notes |
|---|---|---|---|
| Neodymium magnets, 3 mm diameter x 2 mm | [Amazon](https://www.amazon.com/dp/B0F13MN2SC) | almost every piece | Choose the 3 x 2 mm size. For another size, change `magnet_diameter` and `magnet_thickness` in `settings.scad`. |
| Magnetic connector, 3 contacts, male and female half | [Adafruit 5360](https://www.adafruit.com/product/5360) | cubes with connector holes, battery case | The holes are made for a 15 x 4 x 3 mm housing; measure yours before printing. One half per hole, pushed in from the inside and held with a dot of CA glue. |
| Small LED with a built-in resistor, such as an LED sequin | [Adafruit 1755](https://www.adafruit.com/product/1755) (red), [other colors](https://www.adafruit.com/category/263) | cubes that light up | Any color works. It must be small and include a resistor. Sits inside the cube behind a translucent signal color. |
| USB-C battery pack with a slide switch, about 60 x 40 x 16 mm | [Amazon](https://www.amazon.com/dp/B0HNH4B9Y6) | battery case | The case was measured on this pack. Another pack needs other openings. |
| Mini toggle switch, 3 pins, ON/ON (MTS-102), with nut | [Amazon](https://www.amazon.com/dp/B0799HC3VY) | battery case | A second switch besides the one on the pack. It must be ON/ON: it sends power down one of two lines, so "off" can feed a bypass line. 6 mm threaded bushing, body 13.2 x 7.9 x 9.5 mm. |
| Z-scale power chassis | [Amazon](https://www.amazon.com/dp/B076CRSCZW) | cargo tub | The tub's rough cut-out was scanned from this chassis. |
| Z-scale track | [Amazon](https://www.amazon.com/dp/B006R0MEOW) | cargo tub, track ramp | |
| Z-scale feeder cable | [Amazon](https://www.amazon.com/dp/B01NBCZS7X) | track | Brings power to the rails. |
| Thin hook-up wire and solder | any | wired cubes, battery case | |
| CA (super) glue | any | magnet caps, connectors, panels, clover block, scenery magnets | |

Shops change their listings, so check the size and type before you order.

## How many per piece

| Piece | Magnets | Printed caps | Also |
|---|---|---|---|
| Cube without connectors | 8 | 4 | |
| Cube with two lids, no connectors | 8 | 0 | |
| Cube with connectors | fewer: a corner beside a connector hole has no magnet, and all six holes leave none | one per top magnet | one connector half per hole |
| Grid 3 x 3 | 40 | 20 | |
| Grid 4 x 4 | 56 | 28 | |
| Battery case | 37 | 18 | 1 battery pack, 1 toggle switch with nut, 1 female connector half |
| Door, window or fence | 4 | 4 (the cap from `panels.scad`) | |
| Fence corner | 6 | 6 (the cap from `panels.scad`) | |
| Clover block | 8 | 0 | |
| Each scenery piece | 4 | 0 | these magnets are glued in; all the others stay loose |

These counts are for 3 x 2 mm magnets. For cubes, grids and the battery case OpenSCAD prints the exact numbers for your settings in its console.

## Filament

PLA, 0.4 mm nozzle, 0.2 mm layers. A block uses 1 to 3 colors, 4 with a signal trace.

## Safety

Small magnets are dangerous if swallowed. Glue the caps well, check the pieces now and then, and throw out any that crack.
The battery case holds a lithium pack: stop using it if the case or the pack is damaged.
