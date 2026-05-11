function Script_spawn_bells() {
    show_debug_message("cript_spawn_bells() is running!");

    var hero_x = Obj_hero.x;
    var hero_y = Obj_hero.y;
    var radar_radius = 32; // Radius of invisible circle

    // Destroy previous bells if they exist
    with (Obj_bell) {
        instance_destroy();
    }

    // Check if keys exist
    if (instance_number(Obj_key) == 0) {
        show_debug_message(" No Obj_key instances found!");
        return; // Stop execution if no keys exist
    }

    // Loop through all key instances and create a bell for each
    with (Obj_key) {
        var key_direction = point_direction(hero_x, hero_y, x, y);
        show_debug_message("Key found at (" + string(x) + "," + string(y) + ") - Direction: " + string(key_direction));

        // Position the bell along the invisible circle around Obj_hero
        var bell_x = hero_x + lengthdir_x(radar_radius, key_direction);
        var bell_y = hero_y + lengthdir_y(radar_radius, key_direction);

        // Create the bell at the calculated position
        var new_bell = instance_create_depth(bell_x, bell_y, 1, Obj_bell);
        show_debug_message("Created Obj_bell at (" + string(bell_x) + "," + string(bell_y) + ")");

        // Rotate the bell to point toward the key
        new_bell.image_angle = key_direction;
    }
}
