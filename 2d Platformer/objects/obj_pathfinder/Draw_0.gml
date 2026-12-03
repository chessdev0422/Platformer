if keyboard_check_pressed(ord("G"))
{
	mp_draw = !mp_draw;
}

if keyboard_check_pressed(ord("H"))
{
	global.enemyShowing = !global.enemyShowing;
}

if mp_draw
{
	draw_set_alpha(0.5);
	mp_grid_draw(global.mp_grid);
	draw_set_alpha(1);
}