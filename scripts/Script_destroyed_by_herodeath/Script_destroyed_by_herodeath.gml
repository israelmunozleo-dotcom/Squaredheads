// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_destroyed_by_herodeath() {
    if (place_meeting(x, y, Obj_bullet)) {
        var bullet = instance_place(x, y, Obj_bullet); // Get the specific bullet that hit
        
        if (bullet != noone) {
			sprite_index=argument0
			destroyed=true
            with (bullet) {
                instance_destroy(); // Destroy only this bullet
            }
        }


	}
	
}
