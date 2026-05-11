/// @description Insert description here
// You can write your code in this editor

if (drawRect) {

    var left   = x - sprite_width/2 + 4;
    var right  = x + sprite_width/2 - 4;
    var bottom = y + sprite_height/2 - 4;
    var top    = bottom - topduration;

    draw_rectangle_colour(
        left, top,
        right, bottom,
        c_lime, c_lime, c_lime, c_lime,
        false
    );
}

draw_self();
