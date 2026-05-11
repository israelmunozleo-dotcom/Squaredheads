// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_randomize_xp(){
 for (var i = 0; i < expl_count; i++)
    {
        expl_off_x[i] = random_range(-bbox_width / 2, bbox_width / 2);
        expl_off_y[i] = random_range(-bbox_height / 2, bbox_height / 2);
    }
}