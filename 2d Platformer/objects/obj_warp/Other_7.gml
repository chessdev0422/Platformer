if image_speed > 0
{
	room_goto(target_rm);
	obj_player.x = target_x;
	obj_player.y = target_y;
	obj_player.coyoteHangTimer = 0;
	obj_player.coyoteJumpTimer = 0;

	image_speed = -1;
}