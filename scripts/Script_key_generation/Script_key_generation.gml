// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_key_generation(){

// Define the safe spawn area (excluding 192px from edges)
var min_x = 200;
var min_y = 200;
var max_x = room_width - 200;
var max_y = room_height - 200;

// LIST to track placed key positions
global.key_positions = ds_list_create();
var max_attempts = 500; // Prevent infinite loops

// ------------------- SPAWN KEYS -------------------
var key_index = 0;
while (key_index < argument0) {
    var attempts = 0;
    var key_x, key_y;
    var valid_position = false;

    // Try to find a valid position within `max_attempts`
    while (!valid_position && attempts < max_attempts) {
        key_x = irandom_range(min_x, max_x);
        key_y = irandom_range(min_y, max_y);
        valid_position = true;

        // Ensure 320px spacing between keys
        for (var j = 0; j < ds_list_size(global.key_positions); j++) {
            var prev_key = global.key_positions[| j]; // Retrieves stored position as [x, y]
            var prev_x = prev_key[0];
            var prev_y = prev_key[1];

            if (point_distance(key_x, key_y, prev_x, prev_y) < 140) {
                valid_position = false;
                break;
            }
        }
        attempts++;
    }

    // Prevent infinite loop freeze
    if (attempts >= max_attempts) {
        show_debug_message(" WARNING: Could not place key after " + string(max_attempts) + " attempts.");
        break; // Exit loop if too many failed attempts
    }

    // If valid, place key and store its position
    instance_create_depth(key_x, key_y, 1, Obj_key);
    ds_list_add(global.key_positions, [key_x, key_y]); // Store position correctly
    key_index++;
}

// Destroy the list safely
if (ds_exists(global.key_positions, ds_type_list)) {
    ds_list_destroy(global.key_positions);
}
Script_spawn_bells(); // Spawn the bells once keys exist
}