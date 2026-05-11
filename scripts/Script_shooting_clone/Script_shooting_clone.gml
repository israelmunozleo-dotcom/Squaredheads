function Script_shooting_clone() {

    // 🔧 REQUIRED: cadence timer
    if (shoot_delay > 0) {
        shoot_delay--;
    }

    var shooting            = mouse_check_button(mb_right);
    var shootingreleased    = mouse_check_button_released(mb_right);

    var shootingpad         = gamepad_button_check(0, gp_shoulderrb);
    var shootingpadreleased = gamepad_button_check_released(0, gp_shoulderrb);

    if (global.shootingEnabled) {

        var aim_x, aim_y;
        var using_gamepad = gamepad_is_connected(0);

        if (using_gamepad) {
            var joyx = gamepad_axis_value(0, gp_axisrh);
            var joyy = gamepad_axis_value(0, gp_axisrv);

            var deadzone = 0.2;

            if (abs(joyx) > deadzone || abs(joyy) > deadzone) {

                var mag = point_distance(0, 0, joyx, joyy);
                joyx /= mag;
                joyy /= mag;

                aim_x = x + joyx * 100;
                aim_y = y + joyy * 100;
            }
            else {
                aim_x = x + lengthdir_x(100, direction);
                aim_y = y + lengthdir_y(100, direction);
            }
        }
        else {
            aim_x = mouse_x;
            aim_y = mouse_y;
        }

        if ((shooting || shootingpad) && shoot_delay == 0 && !instance_place(x,y,Obj_hero)) {

            shoot_delay = 5;
            shootingline = true;

            var bullet_direction = point_direction(x, y, aim_x, aim_y);

          var spawn_dist_x = 8;
var spawn_dist_y = 16;

var bullet = instance_create_depth(
    x + lengthdir_x(spawn_dist_x, bullet_direction),
    y + lengthdir_y(spawn_dist_y, bullet_direction),
    1,
    Obj_bullet
);

bullet.damagetohero=true
            bullet.direction = bullet_direction;
            bullet.speed = 3;
			
        }
        else if (shootingreleased || shootingpadreleased) {
            shootingline = false;
        }
    }
}
