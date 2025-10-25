include <openscad-utilities/common.scad>

wire_d = 3;
inner_r = 4.5;
inner_d = 2 * inner_r - wire_d;
snap_angle = 300;
opening_angle = 260;
cut_height = -wire_d/2.7;

s_hook();
translate([0, 20]) s_hook_open_side();
translate([0, 40]) s_hook_closed_side();
translate([0, 60]) shade_hook();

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
		translate([inner_r, 0]) torus(inner_d, wire_d);
	}
}

module shade_hook() {
	l1 = 3 + wire_d;
	l2 = 5.9 + wire_d;
	l3 = 1;

	xy_cut(cut_height) {
		translate([-inner_r, 0]) torus(inner_d, wire_d);
		rounded_vector([0, l1, 0], d = wire_d);
		rounded_vector([0, l1, 0], [l2, l1, 0], wire_d);
		rounded_vector([l2, l1, 0], [l2, 0, 0], wire_d);
		rounded_vector([l2, 0, 0], [l2 - l3, 0, 0], wire_d);
	}
}

module hook_part(angle) {
	translate([-inner_r, 0]) {
		rotate(angle) {
			translate([inner_r, 0]) sphere(d = wire_d);
		}
		rotate_extrude(angle = angle) {
			translate ([inner_r, 0]) {
				circle(d = wire_d);
			}
		}
	}
}
