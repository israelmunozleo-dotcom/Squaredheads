// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_pause_system(){

if ((keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(0, gp_start))
&& global.controlersEnabled)
{
    global.paused = !global.paused;

    if (global.paused) {
        instance_deactivate_all(true);
			var xpos =camera_get_view_x(view_camera[0])+ camera_get_view_width(view_camera[0])/2+64
	var ypos =camera_get_view_y(view_camera[0])+ camera_get_view_height(view_camera[0])/6+32
	
		var but1 = instance_create_depth(xpos,ypos+56,-1,Obj_pause_button)
		var but2 = instance_create_depth(xpos,ypos+96,-1,Obj_pause_button)
		var but3 = instance_create_depth(xpos,ypos+136,-1,Obj_pause_button)
		var but4 = instance_create_depth(xpos,ypos+176,-1,Obj_pause_button)
		but1.myType=ButtonTypePause.Continue
		but1.myPlace=1
		but1.canChoose=true
		but2.myType=ButtonTypePause.Retry
		but2.myPlace=2
		but2.canChoose=false
		but3.myType=ButtonTypePause.Liberation
		but3.myPlace=3
		but3.canChoose=false
		but4.myType=ButtonTypePause.BackToMenu
		but4.myPlace=4
		but4.canChoose=false
	
		
        global.draw_pause = true;
    } else {
		
        instance_activate_all();
		Script_apply_hero_skin()
		with (Obj_pause_button) {
			instance_destroy()
		}

        global.draw_pause = false;
    }
}

}
