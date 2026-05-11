/// CREATE EVENT (Obj_map_generator)

// Define the 
// ------------------- SPAWN DESTRUCTIBLE WALLS -------------------

// Define safe spawn area for destructible walls (excluding edges)
var WallMin_x = 192;
var WallMin_y = 192;
var WallMax_x = room_width - 192;
var WallMax_y = room_height - 192;

// List to track placed destructible positions
 global.destructible_positions = ds_list_create();

var total_lines = 60; // Number of destructible lines to generate

for (var wall_index = 0; wall_index < total_lines; wall_index++) {
    var valid_position = false;
    var start_x, start_y;
    
    // Try finding a valid starting position
    var attempts = 0;
    while (!valid_position && attempts < 10) { 
        start_x = irandom_range(WallMin_x div 32, WallMax_x div 32) * 32;
        start_y = irandom_range(WallMin_y div 32, WallMax_y div 32) * 32;
        
        // Ensure it doesn't overlap existing objects
        if (!place_meeting(start_x, start_y, Obj_big) &&
            !place_meeting(start_x, start_y, Obj_desctructible)) {
            valid_position = true;
        }

        attempts++;
    }

    if (!valid_position) continue; // Skip if no valid position found

    // Randomly choose between a vertical or horizontal line
    var is_vertical = irandom(1);
    var line_length = irandom_range(3, 6); // Random length between 3-6 blocks

    for (var j = 0; j < line_length; j++) {
        var x_offset = is_vertical ? 0 : j * 32;
        var y_offset = is_vertical ? j * 32 : 0;

        var new_x = start_x + x_offset;
        var new_y = start_y + y_offset;

        // Ensure new block does not overlap with existing objects
        if (!place_meeting(new_x, new_y, Obj_big) &&
            !place_meeting(new_x, new_y, Obj_desctructible)) {

            instance_create_depth(new_x, new_y, 1, Obj_desctructible);
            ds_list_add(global.destructible_positions, [new_x, new_y]);
        }
    }
}



if (ds_exists(global.destructible_positions, ds_type_list)) {
    ds_list_destroy(global.destructible_positions);
    global.destructible_positions = noone;
}