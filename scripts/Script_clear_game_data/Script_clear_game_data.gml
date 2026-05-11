// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_clear_game_data(){
 if (ds_exists(global.key_positions, ds_type_list)) {
        ds_list_destroy(global.key_positions);
        global.key_positions = noone;
    }

    if (ds_exists(global.enemy_positions, ds_type_list)) {
        ds_list_destroy(global.enemy_positions);
        global.enemy_positions = noone;
    }

    if (ds_exists(global.destructible_positions, ds_type_list)) {
        ds_list_destroy(global.destructible_positions);
        global.destructible_positions = noone;
    }

    show_debug_message("🧹 Game Data Cleared!");
}
