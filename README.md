# Hanging Air Plant Holders

These chainable, geometric holders let you hang air plants in a window or anywhere else you'd like some green. Each holder is available in three sizes by default, but the model is parametric and open source so you can customize it to any size you need. 

|||
|-|-|
|![](images/chained.webp)|![](images/cube_with_plant.webp)|
|![](images/double_cube_with_plant.webp)|![](images/diamond_with_plant.webp)|
|![](images/teardrop_with_plant.webp)|![](images/hooks.webp)|

## Printing

PETG or similar filament is required for printing the hooks. PLA will likely break during assembly, and is much more likely to fail over time because it creeps under tension.

PLA works well for the holders. Supports are needed because the model will not self-support during printing. Snug supports or tree supports, limited to just the bottom wires of the print, will produce the best results. The below is an image of the cube holder using paint-on snug supports.

![](images/supports.png)

## Assembly

A few types of hooks are available:

1. The standard s-hook which securely attached two holders together.
2. A s-hook with an more opened end to allow holders to be easily be decoupled from each other.
3. An s-hook with a fully closed loop, and a more open end. I use these ones on string to hang the chains of holders, though either of the other types also works for this.

Because the hooks are designed to not fall off, they can be a little hard to put on. Assembly works best if you line the gap in the hook up with the eyelet, then push the hook on while twisting slightly.

![](images/hook_assembly.webp)

Several holders can be chained in a row, though I recommend not hanging anything too heavy from the chain to prevent the holders from breaking.

## Dimensions

With the default settings, each holder will export in 65mm, 80mm, and 95mm heights (not including the eyelets). The rods that make up each holder are 3.5mm thick.

The hooks are 12mm x 21mm (about 0.5" by 0.8") and have a 3mm wire diameter.

## Models in this Project

|Image|Name|File|Description|
|-|-|-|-|
|![](images/cube_model.webp)|`cube_holder`|`hanging holders.scad`|A holder in the shape of a cube.|
|![](images/double_cube_model.webp)|`cube_holder(double_cube=true)`|`hanging holders.scad`|A holder in the shape of a cube, superimposed with another cube rotated at 120 degrees. Has an open side so plants can be inserted.|
|![](images/teardrop_model.webp)|`teardrop_holder`|`hanging holders.scad`|A teardrop-shaped holder with an extended point on top.|
|![](images/diamond_model.webp)|`diamond_holder`|`hanging holders.scad`|A holder with multiple facets.|
|![](images/s_hook_model.webp)|`s_hook`|`hooks.scad`|A hook design to securely hold two air plant holders together.|
|![](images/s_hook_open_side_model.webp)|`s_hook_open_side`|`hooks.scad`|A hook design to allow two air plant holders to be easily decoupled.|
|![](images/s_hook_closed_side_model.webp)|`s_hook_closed_side`|`hooks.scad`|A hook with a fully closed side that can be tied to string, and an open side that lets holders be easily removed.|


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
