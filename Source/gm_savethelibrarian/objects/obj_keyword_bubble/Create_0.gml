///@desc Init

event_inherited();

selected = false;

type	= 0;
descr	= "..."
draw_set_font(global.font_main);
descr_x			= 0;
descr_y			= -2;
descr_sep		= 8;
descr_wid		= 64;
descr_padding	= 2;
descr_col		= c_black;
descr_scale		= 0.5;
descr_alpha		= 1;
descr_alpha_spd = 0.05;
descr_box_w		= descr_wid*descr_scale;
descr_box_h		= string_height_ext(descr,descr_sep,descr_wid)*descr_scale;

image_speed = 0;
if(!alarm[0]) alarm[0] = global.game_spd*0.25;