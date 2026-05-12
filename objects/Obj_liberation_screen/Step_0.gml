if (input_lock > 0) {
    input_lock -= 1;
}

if (message_timer > 0) {
    message_timer -= 1;
}

var move_up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W")) || gamepad_button_check_pressed(0, gp_padu);
var move_down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S")) || gamepad_button_check_pressed(0, gp_padd);
var action = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(0, gp_face1);
var close_shop = keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(0, gp_face2) || gamepad_button_check_pressed(0, gp_start);

if (input_lock <= 0) {
    if (move_up) {
        selected_skin = max(0, selected_skin - 1);
        audio_play_sound(Snd_flip, 1, false);
    }

    if (move_down) {
        selected_skin = min(array_length(global.skin_names) - 1, selected_skin + 1);
        audio_play_sound(Snd_flip, 1, false);
    }

    if (action) {
        if (global.skin_unlocked[selected_skin]) {
            global.equipped_skin = selected_skin;
            Script_save_skins();
            Script_apply_hero_skin();
            message = "Equipped";
            message_timer = 60;
        } else {
            var key_cost = global.skin_key_costs[selected_skin];
            var cam_cost = global.skin_cam_costs[selected_skin];

            if (global.key_wallet >= key_cost && global.cam_wallet >= cam_cost) {
                global.key_wallet = max(0, global.key_wallet - key_cost);
                global.cam_wallet = max(0, global.cam_wallet - cam_cost);
                global.skin_unlocked[selected_skin] = true;
                global.equipped_skin = selected_skin;
                Script_save_wallet();
                Script_save_skins();
                Script_apply_hero_skin();
                message = "Unlocked";
                message_timer = 60;
            } else {
                message = "Need more keys or cameras";
                message_timer = 90;
            }
        }

        input_lock = 8;
    }

    if (close_shop) {
        var xpos = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]) / 2 + 64;
        var ypos = camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0]) / 6 + 32;

        var but1 = instance_create_depth(xpos, ypos + 56, -1, Obj_pause_button);
        var but2 = instance_create_depth(xpos, ypos + 96, -1, Obj_pause_button);
        var but3 = instance_create_depth(xpos, ypos + 136, -1, Obj_pause_button);
        var but4 = instance_create_depth(xpos, ypos + 176, -1, Obj_pause_button);
        but1.myType = ButtonTypePause.Continue;
        but1.myPlace = 1;
        but1.canChoose = true;
        but2.myType = ButtonTypePause.Retry;
        but2.myPlace = 2;
        but2.canChoose = false;
        but3.myType = ButtonTypePause.Liberation;
        but3.myPlace = 3;
        but3.canChoose = false;
        but4.myType = ButtonTypePause.BackToMenu;
        but4.myPlace = 4;
        but4.canChoose = false;

        global.but1p = true;
        global.but2p = false;
        global.but3p = false;
        global.but4p = false;
        global.draw_pause = true;
        instance_destroy();
    }
}
