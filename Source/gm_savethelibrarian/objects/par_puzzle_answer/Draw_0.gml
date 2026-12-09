///@desc Title & Description

//Self
switch(selected) {
	case false: {anim_ind = 0; break;}
	case true:	{anim_ind = 1; break;}
	default:	break;
}
draw_sprite_ext(sprite_index,anim_ind,x,y,image_xscale,image_yscale,0,c_white,image_alpha);

//Text
var _x = x+descr_x;
var _y = y+descr_y;
draw_text_ext_transformed_colour(
	_x,_y,
	descr,descr_sep,descr_wid,
	descr_scale*image_xscale,descr_scale*image_yscale,0,
	descr_col,descr_col,descr_col,descr_col,descr_alpha
);