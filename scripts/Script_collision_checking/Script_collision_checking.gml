function Script_collision_checking(collision_objects) {
    // Determine the number of steps needed based on the speed
    var steps = max(ceil(abs(xSpeed)), ceil(abs(ySpeed)));

    // Calculate the movement per step
    var xStep = xSpeed / steps;
    var yStep = ySpeed / steps;

    // Move in smaller steps and check for collisions
    for (var i = 0; i < steps; i++) {
        // Check for collisions with all objects in the array
        var collision_detected = false;
        for (var j = 0; j < array_length(collision_objects); j++) {
            var obj = collision_objects[j];

            // Check for horizontal collisions
            if (place_meeting(x + xStep, y, obj)) {
                xSpeed = 0; // Stop horizontal movement
                collision_detected = true;
                break; // Exit the loop
            }

            // Check for vertical collisions
            if (place_meeting(x, y + yStep, obj)) {
                ySpeed = 0; // Stop vertical movement
                collision_detected = true;
                break; // Exit the loop
            }
        }

        // If a collision was detected, stop moving
        if (collision_detected) {
            break;
        }

        //// Move the object
        //x += xStep;
        //y += yStep;
    }
}
