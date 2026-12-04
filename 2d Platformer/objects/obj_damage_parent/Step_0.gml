if follow != noone && instance_exists(follow)
{
	x = follow.x;
	y = follow.y;
	if place_meeting(x, y, follow)
	{
		alarm[0] = 5;	
	}
	visible = false;
}