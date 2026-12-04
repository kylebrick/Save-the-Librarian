///@desc Title & Self

//Title
scr_set_global_font();
switch(object_index) {
	case obj_main_menu_checkbox_dithering:	{title = "Text Dither";	break;}
	case obj_main_menu_checkbox_debug:		{title = "Debug Mode";	break;}
	default:								{						break;}
}
draw_set_color(c_white); draw_set_halign(fa_center);
draw_text(x-txt_x_offset,y-txt_y_offset,title);
draw_set_color(c_white); draw_set_halign(fa_left);

//Self
draw_sprite_ext(
	sprite_index,image_index,
	x,y,scale_x,scale_y,
	0,c_white,1
);

//Ticked / Not
if(pressed) {
	if(image_index < image_number-1) image_speed = press_spd;
	else {
		image_index = image_number-1;
		image_speed = 0;
	}
}
else {
	if(image_index > 0)	image_speed = -press_spd;
	else {
		image_index = 0;
		image_speed = 0;
	}		
}

//Scale
if(point_in_rectangle(
	global.cursor.x,global.cursor.y,
	bbox_left,bbox_top,bbox_right,bbox_bottom
)) {

	scale_x_to = hover_scale_x;
	scale_y_to = hover_scale_y;
}
else {
	scale_x_to = 1;
	scale_y_to = 1;
}

scale_x = lerp(scale_x,scale_x_to,scale_spd);
scale_y = lerp(scale_y,scale_y_to,scale_spd);