if !global.enemyShowing { exit; } 

//event_inherited();

if damageShader && sprite_index != deathSpr
{
	shader_set(dmgFlashShd);
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * face, image_yscale, 0, image_blend, 1);

shader_reset();

draw_set_font(small_font);
draw_text(x, y + 20, hp);

var _is_touching = place_meeting(x, y, obj_wall);
    
if (_is_touching)
{
    draw_set_color(c_red);
}
else
{
    draw_set_color(c_lime);
}
	
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
    
draw_set_color(c_white);

draw_path(path, x, y, false);