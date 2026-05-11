/// @description Insert description here
// You can write your code in this editor
initialX=x
initialY=y
xSpeed = 0;
ySpeed =0;
Script_apply_hero_skin()
/// QUANTUM SHIFT MECHANICS
effectivness=0
activated = false;
roomFade = 0;
///RADAR
radar=false
///SHOOT MECHANICS
shoot_delay = 0
origin=true
bulletlife=50
instance_create_depth(x,y,0,Obj_hero_eye)



///chain draw

lastright=true
lastleft=false
lastup=false
jumpingchains=false
///CLONE MECHANICS///

recording = false;
playback = false;
recorded_data = ds_list_create();

clone = noone;
clone_alarm=false

clone_record_time = 0;
timetoclone=game_get_speed(gamespeed_fps)
clone_record_limit = timetoclone * 5; // 5 seconds

possibleGravity= array_create(1)
possibleGravity[0]=.09

possibleJumpSpeedMeter= array_create(1)
possibleJumpSpeedMeter[0]=-4

possibleRunSpeedMeter= array_create(1)
possibleRunSpeedMeter[0]=4



possessing = false;
possess_target = noone;


///SPEEDS///
global.GravityMeter=possibleGravity[0]
global.JumpSpeedMeter=possibleJumpSpeedMeter[0]
global.RunSpeedMeter=possibleRunSpeedMeter[0]

doublejump=false
doublejumpalarm=false
runSpeed=global.RunSpeedMeter
jumpSpeed=global.JumpSpeedMeter
gameGrav=global.GravityMeter

///MASK///

myState=PlayerState.Moving
/////MOVEMENT VARIABLES
//xSpeed = 0;
//ySpeed = 0;
//runSpeed = 4; // Adjust to your preferred speed
//jumpSpeed = -6;
//gameGrav = 0.2;
