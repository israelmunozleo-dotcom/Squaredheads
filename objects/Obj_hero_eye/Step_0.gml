/// @description Insert description here
// You can write your code in this editor
/// STEP EVENT (Obj_hero_eye)
/// GAMEPAD INPUT
var using_gamepad = gamepad_is_connected(0);

var aim_x, aim_y;

if (using_gamepad) {
    var joyx = gamepad_axis_value(0, gp_axisrh);
    var joyy = gamepad_axis_value(0, gp_axisrv);

    // Deadzone (IMPORTANT)
    var deadzone = 0;

    if (abs(joyx) > deadzone || abs(joyy) > deadzone) {
        // Virtual aim point in stick direction
        aim_x = Obj_hero.x + joyx * 100;
        aim_y = Obj_hero.y + joyy * 100;
    }
    else {
        // Stick idle → keep last direction
        aim_x = x;
        aim_y = y;
    }
}
else {
    // Mouse aiming
    aim_x = mouse_x;
    aim_y = mouse_y;
}

/// AIM DIRECTION
var angle = point_direction(Obj_hero.x, Obj_hero.y, aim_x, aim_y);
var distance = point_distance(Obj_hero.x, Obj_hero.y, aim_x, aim_y);

/// EYE RANGE
var max_distance = Obj_hero.sprite_width / 4;
distance = min(distance, max_distance);

/// POSITION EYE
x = Obj_hero.x + lengthdir_x(distance, angle);
y = Obj_hero.y + lengthdir_y(distance, angle);

/// SHOOTING
if (global.controlersEnabled) {
    Script_shooting();
}

/// SHOOT DELAY
if (shoot_delay > 0) {
    shoot_delay--;
}

