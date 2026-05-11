/// @description Insert description here
// You can write your code in this editor
// Ignore mouse if controller is active
if (gamepad_is_connected(0)) exit;

var index = myPlace - 1;

// Safety
if (index < 0 || index >= global.sc_count) exit;

// Only allow if unlocked
if (!global.sc_unlocked[index]) exit;

// Go to the correct room
room_goto(global.sc_rooms[index]);
global.effectivness = 0;
