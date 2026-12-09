///@desc Title & Description

//Box
var _x		= x+descr_x;
var _y		= y+descr_y;
var _x_off	= descr_padding;
var _y_off	= descr_padding;
draw_set_alpha(descr_alpha);
draw_set_color(c_black);
draw_rectangle(
	_x-_x_off,
	_y-_y_off,
	_x+_x_off+descr_box_w,
	_y+_y_off+descr_box_h-4,
	false
);
draw_set_color(c_white);
draw_set_alpha(1);

//Text
draw_text_ext_transformed_colour(
	_x,_y,
	descr,descr_sep,descr_wid,descr_scale,descr_scale,0,
	descr_col,descr_col,descr_col,descr_col,descr_alpha
);

//Self
draw_self();