/// @description Insert description here
// You can write your code in this editor
cam_tv = view_camera[1];
cam_tv2 = view_camera[0];

// Starting zoom (too close)
zoom_start =1;    // very zoomed in
zoom_target = 2;     // full reveal
zoom_speed = 0.004;
zooming=false
zoom = zoom_start;
zoomx=64
zoomy=32
newmargx=true
newmargy=true
// Save original camera size

base_w = camera_get_view_width(cam_tv);
base_h = camera_get_view_height(cam_tv);

base_w2 = camera_get_view_width(cam_tv2);
base_h2 = camera_get_view_height(cam_tv2);
// Apply starting zoom
camera_set_view_size(cam_tv, base_w * zoom, base_h * zoom);

// Start first alarm = zoom reveal
alarm[0] = 300  // time before zoom starts (optional)