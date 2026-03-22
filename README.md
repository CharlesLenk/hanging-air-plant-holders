# Hanging Air Plant Holders

Project description

Printed images

![](images/models.png)

|||
|-|-|
|![](images/image.jpg)|![](images/image.jpg)|

## Printing

The holders must be printed with supports. Any material can be used to print the holders, thought a material like PLA that's easier to separate from supports is recommended.

PETG or similar filament is required for printing the hooks. PLA is not recommended because it is brittle and loosens more over time when under tension, making it likely to fail.

Snug supports or tree supports, limited to just the bottom wires of the print will produce the best results. Whether the top wires need support will depend on the material you're using, and your printer's calibration.

The below is an image of the cube holder using PrusaSlicer's paint-on support option with snug supports. The supports are configured using the "For support enforcers only" option. The bottom wires and the sides of the bottom eyelet need support.

![](images/supports.png)

## Assembly

## Dimensions

With the default settings, each holder is 80mm (about 3-1/8") tall, not including the eyelets. The rods that make up each holder are 3.5mm thick.

## Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/image.jpg)|`example_model`|`example.scad`|An example for this table.|

# Project Setup for Local Editing

Everything below this point is only relevant if you want to download this project and make edits.

## Cloning this Repository

This project uses a submodule for common SCAD code. If the submodule is not initialized, the `openscad-utilities` directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone [Project URL] --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting Model Files

There are two options for exporting the models:

1. Manually through the [OpenSCAD](https://openscad.org/) UI.
2. Through the provided export script.

As of 2024, the OpenSCAD development preview uses a new rendering engine called Manifold. Using the development preview with Manifold will render the models many times faster, regardless of how you export this project.

### 1. Exporting Manually

The `export map.scad` file contains an `if/else` condition where the call to generate each part can be seen. You can either write OpenSCAD code using these calls to build up a print plate, or the part "name" can be manually edited to select each part, which can then be rendered and exported through the OpenSCAD UI like any other project.

### 2. Exporting using the Script

The export script, `export.py`, depends on the [SCAD Export](https://github.com/CharlesLenk/scad_export) library. To use this script follow the instructions in the SCAD Export documentation.
