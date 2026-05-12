function Script_apply_hero_skin(){
    if (!variable_global_exists("skin_sprites")) {
        Script_load_skins();
    }

    var skin_index = clamp(global.equipped_skin, 0, array_length(global.skin_sprites) - 1);
    global.hero_sprite = global.skin_sprites[skin_index];
    global.hero_tint = global.skin_tints[skin_index];

    if (instance_exists(Obj_hero)) {
        with (Obj_hero) {
            sprite_index = global.hero_sprite;
            image_blend = global.hero_tint;
        }
    }
}
