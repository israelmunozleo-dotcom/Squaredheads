// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_shooting() {

    var shooting            = mouse_check_button(mb_right);
    var shootingreleased    = mouse_check_button_released(mb_right);

    var shootingpad         = gamepad_button_check(0, gp_shoulderrb);
    var shootingpadreleased = gamepad_button_check_released(0, gp_shoulderrb);

    if (global.shootingEnabled) {

        /// DETERMINE AIM SOURCE
        var aim_x, aim_y;
        var using_gamepad = gamepad_is_connected(0);

        if (using_gamepad) {
            var joyx = gamepad_axis_value(0, gp_axisrh);
            var joyy = gamepad_axis_value(0, gp_axisrv);

            var deadzone = 0.2;

            if (abs(joyx) > deadzone || abs(joyy) > deadzone) {

                // Normalize stick direction
                var mag = point_distance(0, 0, joyx, joyy);
                joyx /= mag;
                joyy /= mag;

                // Virtual aim point
                aim_x = x + joyx * 100;
                aim_y = y + joyy * 100;
            }
            else {
                // Stick idle → shoot in last facing direction
                aim_x = x + lengthdir_x(100, direction);
                aim_y = y + lengthdir_y(100, direction);
            }
        }
        else {
            // Mouse aiming
            aim_x = mouse_x;
            aim_y = mouse_y;
        }

        /// SHOOT
        if ((shooting || shootingpad) && shoot_delay == 0) {

            shoot_delay = 5; // fire rate
            shootingline = true;
			shot_this_frame = true;
	
            var bullet_direction = point_direction(x, y, aim_x, aim_y);

var spawn_dist_x = 8;
var spawn_dist_y = 16;

var bullet = instance_create_depth(
    x + lengthdir_x(spawn_dist_x, bullet_direction),
    y + lengthdir_y(spawn_dist_y, bullet_direction),
    1,
    Obj_bullet
);

					bullet.damagetohero=false	
            bullet.direction = bullet_direction;
            bullet.speed = 3;
			
        }
        else if (shootingreleased || shootingpadreleased) {
            shootingline = false;
			shoot_delay=0
			shot_this_frame = false;
        }
    }
}
