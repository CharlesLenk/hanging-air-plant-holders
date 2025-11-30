# Hanging Air Plant Holders

![](images/models.png)

## Printing

### Materials

The holders must be printed with supports. Any material can be used to print the holders, thought a material like PLA that's easier to separate from supports is recommended.

PETG or similar filament is required for printing the hooks. PLA is not recommended because it is brittle and loosens more over time when under tension, making it likely to fail.

### Supports

Snug supports or tree supports, limited to just the bottom wires of the print will produce the best results. Whether the top wires need support will depend on the material you're using, and your printer's calibration.

The below is an image of the cube holder using PrusaSlicer's paint-on support option with snug supports. The supports are configured using the "For support enforcers only" option. The bottom wires and the sides of the bottom eyelet need support.

![](images/supports.png)

## Dimensions

With the default settings, each holder is 80mm (about 3-1/8") tall, not including the eyelets. The rods that make up each holder are 3.5mm thick.

## Cloning this Repository

This project uses a submodule for some common SCAD code. If the submodule is not initialized, the `openscad-utilities` directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone https://github.com/CharlesLenk/hanging-air-plant-holders.git --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting

This project can be exported using [OpenSCAD](https://openscad.org/).

To export a number of holders with different parameters, [SCAD Export](https://github.com/CharlesLenk/scad-export) can be used. For example, the `export.py` in this repository exports each holder in three heights: 65mm, 80mm, and 95mm.
