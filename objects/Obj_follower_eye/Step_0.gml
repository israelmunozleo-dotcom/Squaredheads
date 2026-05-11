/// @description Insert description here
// You can write your code in this editor
// Base position (center of the eye)
// Direction from eye center to hero
var angle = point_direction(
    eye_center_x,
    eye_center_y,
    Obj_hero.x,
    Obj_hero.y
);

// Distance from eye center to hero
var dist = point_distance(
    eye_center_x,
    eye_center_y,
    Obj_hero.x,
    Obj_hero.y
);

// Clamp distance to pupil radius
dist = clamp(dist, 0, max_distance);

// Set position (NO incremental movement)
x = eye_center_x + lengthdir_x(dist, angle);
y = eye_center_y + lengthdir_y(dist, angle);
