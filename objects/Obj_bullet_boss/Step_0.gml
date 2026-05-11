/// @description Insert description here
// You can write your code in this editor
/// STEP EVENT (Obj_bullet)

// Move in the set direction
speed=4
var lastHeroDir = point_direction(x, y, Obj_hero.x,Obj_hero.y);
if !lockedPoss{
direction=lastHeroDir
lockedPoss=true
}else if lockedPoss{
	speed=8
	
}
