///@desc Init

type			= 0;

x_to			= xstart;
y_to			= ystart;
y_offset		= ystart-84;
move_spd		= 0.1;

state			= 0;
selected		= false;
init_delay		= 2;

draw_set_font(global.font_main);
descr			= "* Creating keywords for the journal search." //finding peer reviewed articles, developing the structure of the paper, parsing a quote, citing your sources, and finding a physical copy of the journal.";
descr_x			= -22;
descr_y			= -12;
descr_sep		= 8;
descr_wid		= 64;
descr_padding	= 2;
descr_col		= c_black;
descr_scale		= 0.75;
descr_alpha		= 1;
descr_alpha_spd = 0.05;
descr_box_w		= descr_wid*descr_scale;
descr_box_h		= string_height_ext(descr,descr_sep,descr_wid)*descr_scale;

anim_ind		= 0;
scale_x_to		= image_xscale	;
scale_y_to		= image_yscale	;
scale_spd		= 0.25			;
hover_scale		= 1.025;

sfx_once		= false;

image_speed = 0;

alarm[0] = global.game_spd*init_delay;

function _press_button() {
	if(selected)	selected = false;
	else			selected = true ;
	audio_play_sound(sfx_button_select,0,false);
}