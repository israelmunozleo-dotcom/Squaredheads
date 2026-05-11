function Script_move_state_enemy_1() {
    // PHYSICS BLOCK COLLISION CHECK
    var Ontheground = place_meeting(x, y + 1, Obj_block) || 
                      place_meeting(x, y + 1, Obj_clone) ||
                      place_meeting(x, y + 1, Obj_big) ||
                      place_meeting(x, y + 1, Obj_desctructible);

    // RANDOMIZE DIRECTION IF ALARM IS EXPIRED
    if (alarm[0] < 0) { 
        xSpeed = choose(-1, 1) * runSpeed; // Choose left (-1) or right (1)
        alarm[0] = 60; // Set timer for next movement change (1 second)
    }

    // COLLISION CHECK - Reverse if hitting a wall
    if (place_meeting(x + xSpeed, y, Obj_block) || 
        place_meeting(x + xSpeed, y, Obj_big) || 
        place_meeting(x + xSpeed, y, Obj_desctructible)) {
        xSpeed = -xSpeed; // Reverse direction
    }

    // APPLY MOVEMENT
    x += xSpeed;

    // UNSTUCK LOGIC

}
