///@desc Confirm & Transition

draw_self();

image_xscale	= lerp(image_xscale,scale_x_to,scale_spd);
image_yscale	= lerp(image_yscale,scale_y_to,scale_spd);

if(global.pl_character != noone) {
	image_index = 1;
	y			= lerp(y,y_to-2,move_spd);
	
	if(place_meeting(x,y,obj_cursor)) {
		image_index = 1;
		scale_x_to	= hover_scale;
		scale_y_to	= hover_scale;
	}
	else {
		image_index = 0;
		scale_x_to	= 1;
		scale_y_to	= 1;
	}
}
else {
	image_index = 0;
	y			= lerp(y,ystart,move_spd);
}