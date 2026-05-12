/// @description Insert description here
// You can write your code in this editor

if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

	

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var move_right = gamepad_button_check_pressed(0,gp_padr)
var move_left = gamepad_button_check_pressed(0,gp_padl)
var move_up = gamepad_button_check_pressed(0,gp_padu)
var move_down = gamepad_button_check_pressed(0,gp_padd)
var move_vertical = gamepad_axis_value(0, gp_axislv); // Left stick horizontal movement
var move_horizontal = gamepad_axis_value(0, gp_axislh); // Left stick horizontal movement
var action =gamepad_button_check_pressed(0,gp_face1)
/// ===============================
/// SCENARIO SELECTION – STEP EVENT
/// ===============================

// Safety
if (!global.controlersEnabled) exit;

/// -------------------------------
/// INPUT
/// -------------------------------
var left  = move_left  || move_horizontal < -0.9;
var right = move_right || move_horizontal >  0.9;
var up    = move_up    || move_vertical   < -0.9;

/// -------------------------------
/// INPUT GATE
/// -------------------------------
if (!global.canChoose) exit;

var index = myPlace - 1;

// Safety
if (index < 0 || index >= global.sc_count) exit;

var selected = (index == global.sc_index);
var unlocked = global.sc_unlocked[index];


if (unlocked) {
    if (selected) {
        image_index = available_colors[1]; // selected + unlocked
		draw_stats=true
    } else {
        image_index = available_colors[0]; // idle + unlocked
			draw_stats=false
    }
} else {
    if (selected) {
        image_index = available_colors[3]; // selected + locked
		draw_stats=true
    } else {
        image_index = available_colors[2]; // locked
			draw_stats=false
    }
}

/// -------------------------------
/// LEFT / RIGHT SELECT DIFFERENT BUTTON
/// -------------------------------
var dir = 0;

if (right) dir = 1;
if (left)  dir = -1;

if (dir != 0) {

switch room{
	case Rm_Select_stage_1:
    global.sc_index = clamp(
        global.sc_index + dir,
        0,
        global.sc_count - 1
    );
	
	break;
}
    global.canChoose = false;
    alarm[0] = alarmtime;
if !audio_is_playing(Snd_blip)
    audio_play_sound(Snd_blip, 1, false);
}


/// -------------------------------
/// ACTION → ENTER SCENARIO
/// -------------------------------
if (action) {

    if (global.sc_unlocked[global.sc_index]) {

        room_goto(global.sc_rooms[global.sc_index]);
		
        global.effectivness = 0;
    }
}



/// ===============================
/// SCENARIO BUTTON – VISUAL STATE
/// ===============================


break;

		
		case ButtonSource.KeysAndMouse:
	
var index = myPlace - 1;

// Safety
if (index < 0 || index >= global.sc_count) exit;

var selected = selectedmouse
var unlocked = global.sc_unlocked[index];



if (unlocked) {
    if (selectedmouse) {
        image_index = available_colors[1]; // selected + unlocked

    } else {
        image_index = available_colors[0]; // idle + unlocked

    }
} else {
    if (selected) {
        image_index = available_colors[3]; // selected + locked
		
    } else {
        image_index = available_colors[2]; // locked
		
    }
}
		
		
		break;
	
	
	
	
	
	
	
}
