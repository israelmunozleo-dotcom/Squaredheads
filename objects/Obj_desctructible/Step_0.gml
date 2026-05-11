/// @description Insert description here
// You can write your code in this editor
Script_destroyed_by_bullet(Spr_destructible_destroyed)
if(destroyed){
	if(image_index>=4){
		instance_create_depth(x,y,1,Obj_desctructible_transpartent)
        instance_destroy(); // Destroy this object itself
        audio_play_sound(Snd_block_destroyed, 0, false);
    }
}