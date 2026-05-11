

global.sc_count = 40;
global.sc_unlocked = array_create(global.sc_count, 0);

// Default: first scenario unlocked
global.sc_unlocked[0] = 1;

if (file_exists("levels_1.ini")) {
    ini_open("levels_1.ini");

    for (var i = 0; i < global.sc_count; i++) {
        global.sc_unlocked[i] = ini_read_real(
            "levels_1",
            "SC_1_" + string(i + 1),
            (i == 0) ? 1 : 0
        );
    }

    ini_close();

}


Script_load_keys()
Script_load_cams()
Script_load_wallet()
Script_load_skins()
Script_apply_hero_skin()
Script_load_times()
Script_load_clones()
Script_load_ratings()
