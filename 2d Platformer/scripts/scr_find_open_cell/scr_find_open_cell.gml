function scr_find_open_cell(_x, _y)
{
    var _max_radius = 4;

    var _start_x = floor(_x / CELL_SIZE);
    var _start_y = floor(_y / CELL_SIZE);

    var _best_x = 0;
    var _best_y = 0;
    var _best_distance = infinity;
    var _found = false;

    for (var _yy = -_max_radius; _yy <= _max_radius; _yy++)
    {
        for (var _xx = -_max_radius; _xx <= _max_radius; _xx++)
        {
            var _cell_x = _start_x + _xx;
            var _cell_y = _start_y + _yy;

            if (mp_grid_get_cell(global.mp_grid, _cell_x, _cell_y) == 0)
            {
                var _check_x = (_cell_x + 0.5) * CELL_SIZE;
                var _check_y = (_cell_y + 0.5) * CELL_SIZE;

                var _distance = point_distance(
                    _x,
                    _y,
                    _check_x,
                    _check_y
                );

                if (_distance < _best_distance)
                {
                    _best_distance = _distance;
                    _best_x = _check_x;
                    _best_y = _check_y;
                    _found = true;
                }
            }
        }
    }

    return {
        found: _found,
        x: _best_x,
        y: _best_y
    };
}