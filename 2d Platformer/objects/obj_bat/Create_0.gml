// Inherit the parent event
event_inherited();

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

state = enemy_states.chase;

isAttacking = false;

path = path_add();
path_found = false;

pathTimer = 0;
pathFrames = 5;
pathIndex = 0;