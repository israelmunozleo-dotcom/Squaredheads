function Script_setup_skin_catalog(){
    global.skin_names = [
        "Original",
        "Emerald",
        "Amber",
        "Violet",
        "Cobalt",
        "Crimson",
        "Silver",
        "Gold"
    ];

    global.skin_key_costs = [0, 3, 5, 8, 12, 18, 25, 40];
    global.skin_cam_costs = [0, 0, 0, 3, 5, 8, 15, 30];
    global.skin_sprites = [
        Spr_hero,
        Spr_hero,
        Spr_hero,
        Spr_hero,
        Spr_hero,
        Spr_hero,
        Spr_hero,
        Spr_hero
    ];
    global.skin_tints = [
        c_white,
        make_colour_rgb(70, 220, 120),
        make_colour_rgb(240, 170, 40),
        make_colour_rgb(180, 100, 240),
        make_colour_rgb(80, 150, 255),
        make_colour_rgb(230, 70, 80),
        make_colour_rgb(190, 210, 220),
        make_colour_rgb(255, 220, 80)
    ];
}

function Script_save_skins(){
    ini_open("skins.ini");
    ini_write_real("skins", "equipped_skin", global.equipped_skin);

    for (var i = 0; i < array_length(global.skin_unlocked); i++) {
        ini_write_real("skins", "skin_" + string(i) + "_unlocked", global.skin_unlocked[i]);
    }

    ini_close();
}

function Script_load_skins(){
    Script_setup_skin_catalog();
    global.equipped_skin = 0;
    global.skin_unlocked = array_create(array_length(global.skin_names), false);
    global.skin_unlocked[0] = true;

    if (file_exists("skins.ini")) {
        ini_open("skins.ini");
        global.equipped_skin = ini_read_real("skins", "equipped_skin", 0);

        for (var i = 0; i < array_length(global.skin_unlocked); i++) {
            global.skin_unlocked[i] = ini_read_real("skins", "skin_" + string(i) + "_unlocked", i == 0);
        }

        ini_close();
    }

    global.equipped_skin = clamp(global.equipped_skin, 0, array_length(global.skin_names) - 1);
    if (!global.skin_unlocked[global.equipped_skin]) {
        global.equipped_skin = 0;
    }
}
