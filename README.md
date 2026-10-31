# Hanging Air Plant Holders

Geometric, hanging air plant holders that can be chained together. The model comes in four designs, and is parametric to allow
difference sizes.

![](images/models.png)

|||
|-|-|
|![](images/chained.webp)|![](images/pyramid.webp)|

## Printing

The holders must be printed with supports. Any material can be used to print the holders, thought a material like PLA that's easier to separate from supports is recommended.

PETG or similar filament is required for printing the hooks. PLA is not recommended because it is brittle and loosens more over time when under tension, making it likely to fail.

Snug supports or tree supports, limited to just the bottom wires of the print will produce the best results. Whether the top wires need support will depend on the material you're using, and your printer's calibration.

The below is an image of the cube holder using PrusaSlicer's paint-on support option with snug supports. The supports are configured using the "For support enforcers only" option. The bottom wires and the sides of the bottom eyelet need support.

![](images/supports.png)

## Assembly

Because the hooks are designed to not fall off, they can be a little hard to put on. Assembly works best if you line the gap in the hook up with the eyelet, then push the hook on while twisting slightly.

![](images/assembly.jpg)

## Dimensions

With the default settings, each holder will export in 65mm, 80mm, and 95mm heights (not including the eyelets). The rods that make up each holder are 3.5mm thick.

The hooks are about 1cm x 2cm.

## Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/cube_model-thumb.webp)|`example_model`|`example.scad`|An example for this table.|
|![](images/double_cube_model-thumb.webp)|`example_model`|`example.scad`|An example for this table.|
|![](images/pyramid_model-thumb.webp)|`example_model`|`example.scad`|An example for this table.|
|![](images/diamond_model-thumb.webp)|`example_model`|`example.scad`|An example for this table.|
|![](images/image.jpg)|`example_model`|`example.scad`|An example for this table.|
|![](images/image.jpg)|`example_model`|`example.scad`|An example for this table.|

# Project Setup for Local Editing

Everything below this point is only relevant if you want to download this project and make edits.

## Cloning this Repository

This project uses a submodule for common SCAD code. If the submodule is not initialized, the `openscad-utilities`
directory will be empty, and the project won't render.

To get the submodule code when cloning, add the `--recurse-submodules` option to the clone command. For example:
> `git clone [Project URL] --recurse-submodules`

If you've already cloned the project, run this command in the project root to pull down the submodule:
> `git submodule update --init`

## Exporting Model Files

There are two options for exporting the models:

1. Through the provided [SCAD Export](https://github.com/CharlesLenk/scad_export) script.
2. Manually through the [OpenSCAD](https://openscad.org/) UI.

As of 2024, the OpenSCAD development preview uses a new rendering engine called Manifold. Using the development preview
with Manifold will render the models many times faster, regardless of how you export this project.

### 1. Exporting with the Script

The `export.py` script depends on SCAD Export. To set up SCAD Export and run the script, follow the
[SCAD Export quick start guide](https://github.com/CharlesLenk/scad-export/wiki/1.-Usage#quick-start).

### 2. Exporting Manually

The `export map.scad` file contains an `if/else` condition where the call to generate each model can be seen. You can
either write OpenSCAD code using these calls to build up a print plate, or the model "name" can be manually edited to
select each model, which can then be rendered and exported through the OpenSCAD UI like any other project.
