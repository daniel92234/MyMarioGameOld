///Save level progress
score = global.level_score
global.coins = global.level_coins
lives = global.level_lives
global.powerup = global.level_powerup 
global.reserveitem = global.level_reserveitem 

//Do not save goomba's shoe
if global.level_yoshi = 2
{
    global.yoshi = 0
    global.ycolor = 0
}
else
{
    global.yoshi = global.level_yoshi
    global.ycolor = global.level_ycolor
}

//Reset map star
global.mapstar = 0
