///@desc Init

event_inherited();

x_to				= xstart		;
y_to				= ystart		;
scale_x_to			= image_xscale	;
scale_y_to			= image_yscale	;
scale_spd			= 0.25			;
move_spd			= 0.4			;
move_off			= 168			;
hover_off			= 1				;
hover_scale			= 1.15			;

visible				= false			;
image_speed			= 0;
	
awake				= false			;
state				= 0				;

options_x_offset	= 64			;
options_move_spd	= move_spd/2	;
del_min				= 0.15			;
del_max				= 0.25			;
orig_depth			= depth			;
depth_front			= orig_depth-4	;

sfx_once			= false			;