///@desc Init

x_to			= xstart;
y_to			= ystart;
y_offset		= ystart+32;
move_spd		= 0.1;

state			= 0;
init_delay		= 1;

draw_set_font(global.font_main_dith);
descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";
descr_x			= -96;
descr_y			= 14;
descr_sep		= 9;
descr_wid		= 264;
descr_padding	= 4;
descr_col		= c_white;
descr_scale		= 0.75;
descr_alpha		= 0;
descr_alpha_spd = 0.05;
descr_box_w		= descr_wid*descr_scale;
descr_box_h		= string_height_ext(descr,descr_sep,descr_wid)*descr_scale;

image_speed = 0;

alarm[0] = global.game_spd*init_delay;