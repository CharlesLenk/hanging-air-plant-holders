include <openscad-utilities/common.scad>

default_size = 80;
edge_d = 3.5;

cube_holder(default_size);
translate([0, default_size])
	cube_holder(default_size, double_cube = true);
translate([0, 2 * default_size])
	diamond_holder(default_size);
translate([0, 3 * default_size])
	teardrop_holder(default_size);

module cube_holder(height, double_cube = false) {
	eyelets(height, 30);
	wire_cube();
	if (double_cube) wire_cube(true);
	module wire_cube(has_opening = false) {
		edge_len = height/sqrt(3)/2;
		rotate([45, -atan(1/sqrt(2)), has_opening ? 60 : 0]) {
			translate([edge_len, edge_len, edge_len]) {
				X = 0; Y = 1; Z = 2;
				for (j = [X, Y, Z]) {
					for (i = [0 : 3]) {
						rotate([i * 90, j == Z ? 90 : 0, j == Y ? 90 : 0]) {
							if (!(has_opening && j == Z && i == 0)) {
								should_use_short_edge = has_opening &&
									((j == Y && i == 2) || (j == X && i == 3));

								point_2_x_pos = should_use_short_edge ? 0 : edge_len;
								rounded_vector(
									[-edge_len, edge_len, edge_len],
									[point_2_x_pos, edge_len, edge_len],
									edge_d
								);
							}
						}
					}
				}
			}
		}
	}
}

module diamond_holder(height) {
	eyelets(height, 45);
	for (i = [0 : 3]) {
		rotate(i * 90) {
			translate([0, 0, height/2]) {
				for (i = [1, -1], j = [1, -1]) {
					rounded_vector(
						[i * height/4, height/4, 0],
						[0, height/4, j * height/4],
						edge_d
					);
				}
				rounded_vector(
					[0, height/4, -height/4],
					[0, 0, -height/2],
					edge_d
				);
				rounded_vector(
					[0, height/4, height/4],
					[0, 0, height/2],
					edge_d
				);
			}
		}
	}
}

module teardrop_holder(height) {
	eyelets(height, 45);
	adjusted_height = height / 1.125;
	for (i = [0 : 3]) {
		rotate(i * 90) {
			rounded_vector(
				[-adjusted_height/4, adjusted_height/4, adjusted_height/2],
				[0, adjusted_height/4, adjusted_height/4],
				edge_d
			);
			rounded_vector(
				[adjusted_height/4, adjusted_height/4, adjusted_height/2],
				[0, adjusted_height/4, adjusted_height/4],
				edge_d
			);
			rounded_vector(
				[adjusted_height/4, adjusted_height/4, adjusted_height/2],
				[0, 0, height],
				edge_d
			);
			rounded_vector(
				[0,  adjusted_height/4, adjusted_height/4],
				d = edge_d
			);
		}
	}
}

module eyelets(height, angle, with_platform = false) {
	eyelet_d = 6;
	eyelet_outer_r = eyelet_d/2 + edge_d/2;
	translate ([0, 0, height + eyelet_outer_r]) eyelet();
	translate ([0, 0, -eyelet_outer_r]) {
		if (with_platform) {
			eyelet();
			translate ([0, 0, -eyelet_outer_r - edge_d/2]) {
				cylinder(d = edge_d, h = edge_d/2);
				platform_h = 1;
				translate ([0, 0, -platform_h]) {
					cylinder(d1 = 2 * edge_d, d2 = edge_d, h = platform_h);
					translate([0, 0, -platform_h]) cylinder(d = 25, h = platform_h);
				}
			}
		} else {
			xy_cut(-eyelet_d/2 - 0.8 * edge_d, size = 10) {
				eyelet();
			}
		}
	}

	module eyelet() rotate([90, 0, angle]) torus(eyelet_d, edge_d);
}
