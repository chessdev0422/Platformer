// Inherit the parent event
event_inherited();

deathSpr = spr_bat_death;

//set up 

//knockback --------- /
//vvv--//
knockBackX = 0;//the x of the instance dealing dmg
knockBackY = 0;//the y of inst dmging
knockBackStrengthX = 5;//the strength every frame (x)
knockBackStrengthY = 5;  //(y)
knockBackTimer = 0; //timer to keep track of knockback
knockBackFrames = 20;//length of the knockback
knockBackDamagingInstX = noone;
knockBackDamagingInstY = noone;


//dmg
scr_declare_damage_nonplayer(10);


//states and movement
wall_dir = 0;//make sure to initialize this so saving/loading doesn't break
face = 0;

//the speed the enemy moves at
moveSpd = 3.5;

//attacks
attackTimer = 0; //timer to keep track of the attack
attackPhase = 0; //current phase of the attack

//duration - 60 total frames ( 7 / 60 image_speed)
attackWindupFrames = 20;
attackFrames = 16;
recoveryFrames = 24;

attackSpeed = 8; //the speed of the attack
attackDirection = 0; //the direction of the attack

attackRange = attackFrames * attackSpeed - (2 * attackWindupFrames) - 10;

afterAttackRecoveryTimer = 0; //timer to keep track of after attacks recovery
afterAttackRecoveryFrames = 2.5 * 60; //2.5 seconds after attack until next attack

stateAttack = function() {
	attackTimer++;
	
	show_debug_message(image_index);
	
    //windup
    if (attackPhase == 0)
    {
        if (attackTimer == 1)
        {
            attackDirection = point_direction(obj_player.x, obj_player.y, x, y);
        }

        xspd = lengthdir_x(2, attackDirection);
        yspd = lengthdir_y(2, attackDirection);

        if (attackTimer >= attackWindupFrames)
        {
            attackPhase = 1;
            attackTimer = 0;

            attackDirection = point_direction(x, y, obj_player.x, obj_player.y);
        }
    }

    //dive
    else if (attackPhase == 1)
    {
        xspd = lengthdir_x(attackSpeed, attackDirection);
        yspd = lengthdir_y(attackSpeed, attackDirection);

        if (attackTimer >= attackFrames)
        {
            attackPhase = 2;
            attackTimer = 0;
        }
    }

    //recovery
    else if (attackPhase == 2)
    {
        xspd = 0;
        yspd = 0;

        if (attackTimer >= recoveryFrames)
        {
            isAttacking = false;
            attackPhase = 0;
            attackTimer = 0;
			afterAttackRecoveryTimer = afterAttackRecoveryFrames;
			state = enemy_states.chase;

			image_speed = 0;
			image_index = 0;
        }
    }
	
	var _subPixel = 0.5;
	if place_meeting(x + xspd, y, obj_wall)
	{
		var _pixelCheck = _subPixel * sign(xspd);//sign of xpsd returns essentially the same thing as face
		
		while(!place_meeting(x + _pixelCheck, y, obj_wall))//continue scooting until right up against the wall
		{
			x += _pixelCheck;
		}
		
		xspd = 0; //set xspd to 0 to "collide"
	}
	x += xspd;

	if place_meeting(x, y + yspd, obj_wall)
	{
		var _pixelCheck = _subPixel * sign(yspd);//sign of ypsd returns essentially the same thing as face
		
		while(!place_meeting(x, y + _pixelCheck, obj_wall))//continue scooting until right up against the wall
		{
			y += _pixelCheck;
		}
		
		yspd = 0; //set yspd to 0 to "collide"
	}
	y += yspd;
}

isAttacking = false;

damage = 1;

//states
state = enemy_states.chase;

//paths
path = path_add();
path_found = false;

pathTimer = 0;
pathFrames = 5;
pathIndex = 0;