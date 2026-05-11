/// CREATE EVENT (Obj_map_generator)

// Define the safe spawn area (excluding 192px from edges)
var min_x = 350;
var min_y = 350;
var max_x = room_width - 350;
var max_y = room_height - 350;

// LISTS to track placed objects

 global.enemy_positions = ds_list_create();

// ------------------- SPAWN ENEMIES -------------------
var enemy_index = 0; // Reset counter
while (enemy_index < 80) {
    var enemy_x = irandom_range(min_x, max_x);
    var enemy_y = irandom_range(min_y, max_y);
    var valid_position = true;

    // Ensure 120px spacing between enemies
    for (var j = 0; j < ds_list_size(global.enemy_positions); j++) {
        var prev_enemy = global.enemy_positions[| j];
        var prev_x = prev_enemy[0];
        var prev_y = prev_enemy[1];

        if (point_distance(enemy_x, enemy_y, prev_x, prev_y) < 35) {
            valid_position = false;
            break;
        }
    }

    // Check collision with Obj_big (ensure enemies don't spawn inside)
    if (place_meeting(enemy_x, enemy_y, Obj_big)) {
        valid_position = false;
    }

    // If valid, place enemy and store its position
    if (valid_position) {
        instance_create_depth(enemy_x, enemy_y, 1, Obj_enemy);
        ds_list_add(global.enemy_positions, [enemy_x, enemy_y]);
        enemy_index++;
    }
}




if (ds_exists(global.enemy_positions, ds_type_list)) {
    ds_list_destroy(global.enemy_positions);
    global.enemy_positions = noone;
}

