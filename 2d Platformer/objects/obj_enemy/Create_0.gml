enum enemy_states
{
	idle, 
	chase,
	attacking,
	death,
}


damageShader = false;//whether or not to draw the damage shader
damageShaderTimer = 0; //timer to keep track of shader
damageShaderFrames = 30; //the length of the damage shader to last

depth = -35;