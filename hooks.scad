include <openscad-utilities/common.scad>

wire_d = 3;
inner_r = 3;
inner_d = 2 * inner_r;
snap_angle = 300;
opening_angle = 260;
cut_height = -wire_d/2.7;

s_hook();
translate([0, 20])
 	s_hook_open_side();
translate([0, 40])
 	s_hook_closed_side();

module s_hook() {
	xy_cut(cut_height) {
		hook_part(snap_angle);
		rotate(180) hook_part(snap_angle);
	}
}

module s_hook_open_side() {
	xy_cut(cut_height) {
		hook_part(opening_angle);
		rotate(180) hook_part(snap_angle);
	}
}

module s_hook_closed_side() {
	xy_cut(cut_height) {
		hook_part(opening_angle);
		translate([inner_r + wire_d/2, 0]) torus(inner_d, wire_d);
	}
}

module hook_part(angle) {
	translate([-inner_r - wire_d/2, 0]) {
		rotate(angle) {
			translate([inner_r + wire_d/2, 0]) sphere(d = wire_d);
		}
		rotate_extrude(angle = angle) {
			translate ([inner_r +  + wire_d/2, 0]) {
				circle(d = wire_d);
			}
		}
	}
}
