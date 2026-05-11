/// @description Insert description here
// You can write your code in this editor

if (zooming)

{
camera_set_view_pos(view_camera[1], zoomx, zoomy);
zoomx-=.1
zoomy-=.1
if zoomx<=0{
zoomx=0
}

if zoomy<=0{
zoomy=0
}

    zoom = lerp(zoom, zoom_target, zoom_speed);

if base_w<base_w2 &&  base_h<base_h2{
	
    var new_w = base_w * zoom;

    var new_h = base_h * zoom;

if(new_h>=360){
new_h=360
	
}
if(new_w>=640){
new_w=640
view_visible[0] = true;
view_visible[1] = false;

}
    camera_set_view_size(cam_tv, new_w, new_h);
	
}


    // When finished zooming
    if (abs(zoom - zoom_target) < 0.01)
    {
        zoom = zoom_target;
        zooming = false;




    }
}