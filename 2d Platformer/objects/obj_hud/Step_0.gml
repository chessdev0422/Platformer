if (global.playerDeath)
{
    deathAnimTimer = min(deathAnimTimer + 1, deathAnimFrames);
}
else
{
    deathAnimTimer = 0;
}