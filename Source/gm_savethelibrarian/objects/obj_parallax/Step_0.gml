/// @description Move w/ Camera
var cam_x = camera_get_view_x(view_camera[1]);
var cam_y = camera_get_view_y(view_camera[1]);
if(layer_exists("BGR_PLX_Trees")) {var spd = 0.08; layer_x("BGR_PLX_Trees",cam_x*spd);}