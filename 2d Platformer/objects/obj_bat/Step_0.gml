if global.paused {
	image_speed = 0;
	exit;
	};

mask_index = spr_bat_fly;

image_speed = 1;

event_inherited();

if sprite_index == deathSpr {
	exit;
}
//get "unstuck" from walls that have moved into the enemy in the begin step

//check from each direction
var _rightWall = noone;
var _leftWall = noone;
var _bottomWall = noone;
var _topWall = noone;

var _list = ds_list_create();

var _listSize = instance_place_list(x, y, obj_moving_wall, _list, false);

//loop through all colliding moving walls
for(var i = 0; i < _listSize; i++)
{
	var _listInst = _list[| i];
	
	//if there are walls, get the closest one
	
	//right
	if _listInst.bbox_left - _listInst.xspd >= bbox_right-1
	{
		if !instance_exists(_rightWall) || (_listInst.bbox_left < _rightWall.bbox_left /*check which of the two walls is closest to the enemy*/)
		{
			_rightWall = _listInst;
		}
	}
	
	//left
	if _listInst.bbox_right - _listInst.xspd <= bbox_left+1
	{
		if !instance_exists(_leftWall) || (_listInst.bbox_right > _leftWall.bbox_right /*check which of the two walls is closest to the enemy*/)
		{
			_leftWall = _listInst;
		}
	}
	
	//bottom
	if _listInst.bbox_top - _listInst.yspd >= bbox_bottom-1
	{
		if !instance_exists(_bottomWall) || (_listInst.bbox_top < _bottomWall.bbox_top)
		{
			_bottomWall = _listInst;
		}
	}
	
	//top 
	if _listInst.bbox_bottom - _listInst.yspd <= bbox_top+1
	{
		if !instance_exists(_topWall) || (_listInst.bbox_bottom > _topWall.bbox_bottom)
		{
			_topWall = _listInst;
		}
	}
}

//destroy the ds_list to free memory
ds_list_destroy(_list);


//get out of the walls

	//horizontal----/(includes check for being shoved into a wall)
	//right wall
	if instance_exists(_rightWall) && !place_meeting(bbox_left + _rightWall.xspd, y, obj_wall)
	{
		var _rightDist = bbox_right - x;
		x = _rightWall.bbox_left - _rightDist;
	}
	
	//left wall
	if instance_exists(_leftWall)  && !place_meeting(bbox_right + _leftWall.xspd, y, obj_wall)
	{
		var _leftDist = x - bbox_left;
		x = _leftWall.bbox_right + _leftDist;
	}
	
	
	//vertical--------/
	//bottom wall
	if instance_exists(_bottomWall)
	{
		var _bottomDist = bbox_bottom - y;
		var _targetY = _bottomWall.bbox_top - _bottomDist;
		
		if !place_meeting(x, _targetY, obj_wall)
		{
			y = _targetY;
		}
	}
	
	//top wall
	if instance_exists(_topWall) && _topWall.yspd <= 0
	{
		var _topDist = y - bbox_top;
		var _targetY = _topWall.bbox_bottom + _topDist;
		
		//extra check to avoid being pushed into walls
		if !place_meeting(x, _targetY, obj_wall)
		{
			y = _targetY;
		}
	}


//knockback
if knockBackTimer > 0
{
	knockBackTimer--;
	
	
	var _direction = point_direction(
		knockBackDamagingInstX,
		knockBackDamagingInstY,
		x,
		y
	);
	
	//knockback in the x
	xspd = lengthdir_x(knockBackStrengthX, _direction);
	
	
	//knockback in the y
	yspd = lengthdir_y(knockBackStrengthY, _direction);
	
	//interrupt attacks
    state = enemy_states.idle;
    isAttacking = false;

    with (obj_damage_player)
    {
        if (follow == other)
        {
            instance_destroy();
        }
    }
}

//state machine logic
if state == stateAttack && knockBackTimer <= 0 {
	if (knockBackTimer <= 0)
    {
		stateAttack();
	}
} else {

	sprite_index = spr_bat_fly;

	//grid recovery
	var _recoveringMove = false;

	if (knockBackTimer <= 0)
	{
		var _cellX = floor(x / CELL_SIZE);
		var _cellY = floor(y / CELL_SIZE);

		//check if current cell is blocked
		if (mp_grid_get_cell(global.mp_grid, _cellX, _cellY) != 0)
		{
			var _destination = scr_find_open_cell(x, y);

			if (_destination.found)
			{
				_recoveringMove = true;

				var _direction = point_direction(
					x,
					y,
					_destination.x,
					_destination.y
				);

				xspd = lengthdir_x(moveSpd, _direction);
				yspd = lengthdir_y(moveSpd, _direction);
			}
		}
	}
	
	var _dist = point_distance(
	    x,
	    y,
	    obj_player.x,
	    obj_player.y - global.player_sprite_height
	)
	if (afterAttackRecoveryTimer > 0)
	{
	    afterAttackRecoveryTimer--;
	}
	else if (_dist <= attackRange) && knockBackTimer <= 0
	{
	    isAttacking = true;
		state = stateAttack;
	    attackTimer = 0;
	    attackPhase = 0;

	    attackDirection = point_direction(obj_player.x, obj_player.y, x, y);

	    sprite_index = spr_bat_attack;
	    image_index = 0;
		
		var _attack_dmg_inst = instance_create_depth(x, y, depth - 1, obj_damage_player);
		with (_attack_dmg_inst)
		{
			var _hb_name = sprite_get_name(other.sprite_index) + "_hb";
			var _hb_sprite = asset_get_index(_hb_name);
			
			mask_index = _hb_sprite;
			sprite_index = _hb_sprite;
			image_xscale = other.image_xscale * other.face;
			//show_debug_message(mask_index);
			follow = other;
			image_index = other.image_index;
			damage = other.damage;
		}
	}
	
	//pathfinding
	if (!_recoveringMove)
	{
		if (pathTimer <= 0)
		{
			var _destination = scr_find_open_cell(obj_player.x, obj_player.y - global.player_sprite_height);

			if (_destination.found)
			{
				path_found = mp_grid_path(
					global.mp_grid,
					path,
					x,
					y,
					_destination.x,
					_destination.y,
					true
				);

				if (path_found)
				{
					pathIndex = 1;
				}
			}

			pathTimer = pathFrames;
		}
		else
		{
			pathTimer--;
		}

		if (path_found && knockBackTimer <= 0)
		{
			if (pathIndex < path_get_number(path))
			{
				var _targetX = path_get_point_x(path, pathIndex);
				var _targetY = path_get_point_y(path, pathIndex);

				var _arrive_dist = 2;
				if (point_distance(x, y, _targetX, _targetY) <=_arrive_dist)
				{
					pathIndex++;
				}

				if (pathIndex < path_get_number(path))
				{
					var _direction = point_direction(
						x,
						y,
						path_get_point_x(path, pathIndex),
						path_get_point_y(path, pathIndex)
					);

					xspd = lengthdir_x(moveSpd, _direction);
					yspd = lengthdir_y(moveSpd, _direction);
				}
				else
				{
					xspd = 0;
					yspd = 0;
				}
			}
			else
			{
				xspd = 0;
				yspd = 0;
			}
		}
	}


//set the face

//movement and collisions
	
	
	//x-----------
	
	
	var _subPixel = 0.5;
	
	
	//collide with enemies
	if (knockBackTimer <= 0 && place_meeting(x + xspd, y, obj_bat))
	{
		var _pixelCheck = _subPixel * sign(xspd);

		while(!place_meeting(x + _pixelCheck, y, obj_bat))
		{
			x += _pixelCheck;
		}

		xspd = 0;
	}
	
	
	//collide with walls

	//scoot right up to the wall
	
	if place_meeting(x + xspd, y, obj_wall)
	{
		var _pixelCheck = _subPixel * sign(xspd);//sign of xpsd returns essentially the same thing as face
		
		while(!place_meeting(x + _pixelCheck, y, obj_wall))//continue scooting until right up against the wall
		{
			x += _pixelCheck;
		}
		
		xspd = 0; //set xspd to 0 to "collide"
	}

		//add in the x
		x += xspd;
		
	//y----------
	
	//inherit the player's yspd if they are on a platform
	
	var _checkRad = 100;
	if obj_player.currentFloor != noone 
	&& (obj_player.currentFloor.object_index == obj_moving_wall || obj_player.currentFloor.object_index == obj_semi_solid_moving_wall)
	&& y < obj_player.y && obj_player.currentFloor.yspd < 0 
	&& point_distance(x, y, obj_player.x, obj_player.y - global.player_sprite_height) < _checkRad
	{
		yspd = obj_player.currentFloor.yspd;
	}
	
	//collide with enemies
	if (knockBackTimer <= 0 && place_meeting(x, y + yspd, obj_bat))
	{
		var _pixelCheck = _subPixel * sign(yspd);

		while(!place_meeting(x, y + _pixelCheck, obj_bat))
		{
			y += _pixelCheck;
		}

		yspd = 0;
	}

	
	//collide with walls
	
	//scoot right up to the wall
	var _subPixel = 0.5;
	
	if place_meeting(x, y + yspd, obj_wall)
	{
		var _pixelCheck = _subPixel * sign(yspd);//sign of ypsd returns essentially the same thing as face
		
		while(!place_meeting(x, y + _pixelCheck, obj_wall))//continue scooting until right up against the wall
		{
			y += _pixelCheck;
		}
		
		yspd = 0; //set yspd to 0 to "collide"
	}
	
		//add in the y
		y += yspd;
		
	// enemy separation
	var _other = instance_place(x, y, obj_bat);

	if (_other != noone && _other.id != id)
	{
	    var _direction = point_direction(_other.x, _other.y, x, y);

	    var _pushX = lengthdir_x(0.5, _direction);
	    var _pushY = lengthdir_y(0.5, _direction);

	    if (!place_meeting(x + _pushX, y, obj_wall))
	        x += _pushX;

	    if (!place_meeting(x, y + _pushY, obj_wall))
	        y += _pushY;

	    if (!place_meeting(_other.x - _pushX, _other.y, obj_wall))
	        _other.x -= _pushX;

	    if (!place_meeting(_other.x, _other.y - _pushY, obj_wall))
	        _other.y -= _pushY;
	}
	
	if (knockBackTimer > 0 || xspd == 0)
	{
	    face = sign(x - obj_player.x);
	}
	else
	{
	    face = -sign(xspd);
	}

	if (face == 0) face = 1;
}