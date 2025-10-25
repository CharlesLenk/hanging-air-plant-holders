include <openscad-utilities/common.scad>
use <hanging holder hooks.scad>
use <hanging holders.scad>
use <tripod stand.scad>
use <wall sconces.scad>

name = "";
height = 0;
width = 0;

if (name == "s_hook")
    s_hook();
else if (name == "s_hook_open_side")
    s_hook_open_side();
else if (name == "s_hook_closed_side")
    s_hook_closed_side();
else if (name == "holder_cube")
    cube_holder(height);
else if (name == "holder_double_cube")
    cube_holder(height, double_cube = true);
else if (name == "holder_diamond")
    diamond_holder(height);
else if (name == "holder_teardrop")
    teardrop_holder(height);
