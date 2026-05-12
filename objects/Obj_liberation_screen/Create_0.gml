selected_skin = 0;
message = "";
message_timer = 0;
input_lock = 8;

if (!variable_global_exists("skin_names")) {
    Script_load_skins();
}

global.draw_pause = false;
