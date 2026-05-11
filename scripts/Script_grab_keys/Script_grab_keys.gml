// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_grab_keys() {

    var TouchedKey = instance_place(x, y, Obj_key);

    if (TouchedKey != noone) {
        TouchedKey.grabbed = true;
    }
}