alarm[0] = 5;

 mp_grid_clear_all(global.mp_grid);

//moving obstacles
with (obj_wall) {
		mp_grid_add_rectangle(
			global.mp_grid,
			bbox_left - 16,
			bbox_top - 12,
			bbox_right + 16,
			bbox_bottom + 12
		);
}