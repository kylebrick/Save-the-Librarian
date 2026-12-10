///@desc Self

event_inherited();

//Self
switch(selected) {
	case false: {image_index = 0; break;}
	case true:	{image_index = 1; break;}
	default:	break;
}
draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,0,c_white,image_alpha);

//Text
var _x = x+descr_x;
var _y = y+descr_y;
draw_set_halign(fa_center);
draw_text_ext_transformed_colour(
	_x,_y,
	descr,descr_sep,descr_wid,
	descr_scale*image_xscale,descr_scale*image_yscale,0,
	descr_col,descr_col,descr_col,descr_col,descr_alpha
);
draw_set_halign(fa_left);