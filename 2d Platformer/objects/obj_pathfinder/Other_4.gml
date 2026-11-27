if (variable_global_exists("mp_grid")) {
    if ((global.mp_grid) != undefined) {
        mp_grid_destroy(global.mp_grid);
    }
}

var _cell_width = CELL_SIZE;  
var _cell_height = CELL_SIZE;  

var _h_cells = room_width div _cell_width;
var _v_cells = room_height div _cell_height;

global.mp_grid = mp_grid_create(0, 0, _h_cells, _v_cells, _cell_width, _cell_height);
mp_draw = false;

with (obj_wall) {
		mp_grid_add_rectangle(
			global.mp_grid,
			bbox_left - 16,
			bbox_top - 12,
			bbox_right + 16,
			bbox_bottom + 12
		);
}

alarm[0] = 5;