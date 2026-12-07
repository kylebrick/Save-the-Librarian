///@desc Init

event_inherited();

state				= 0;

x_to				= xstart;
y_to				= ystart-32;
move_spd			= 0.1;

image_speed			= 0;
scale_x_to			= image_xscale	;
scale_y_to			= image_yscale	;
scale_spd			= 0.25			;
hover_off			= 1				;
hover_scale			= 1.05			;

function _press_button() {
	scr_debug_msg("player selected",global.pl_character);
	room_goto_next(); instance_destroy();
}