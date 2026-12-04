enum enemy_states
{
	idle, 
	chase,
	attacking,
	death,
}


damageShader = false;//whether or not to draw the damage shader
damageShaderTimer = 0; //timer to keep track of shader
damageShaderFrames = 10; //the length of the damage shader to last

deathSpr = spr_bat_death;

depth = -35;