///@desc Init

//Type
global.cursor		= self;
cursor_type			= 0; //0 - None; 1 - Default; 2 - Grid; 3 - Puzzle;

button				= noone;
can_press			= true;
pressing			= false;
pressed				= false;
press_delay			= 0.075;

skip_counter		= 0;
skip_counter_spd	= 1;
skip_counter_stage	= 0;
skip_counter_mult	= 40;
skip_cutscene		= false;
game_start			= false;

//Grid
hover_tile			= noone;

//Movement
x_pos				= mouse_x;
y_pos				= mouse_y;
x_to				= x_pos;
y_to				= y_pos;
move_spd			= 0.25;

//Animation
x_scale				= image_xscale; 
y_scale				= image_yscale;
x_scale_to			= x_scale;
y_scale_to			= y_scale;
scale_min			= 1;
scale_max			= 1.15;
scale_spd			= 0.05;
alpha				= 0;
alpha_min			= 0.65;
alpha_max			= 1;
alpha_spd			= 0.45;
alpha_spd_fade_out	= 0.06;
image_speed			= 0;

cursor_default_spr	= spr_cursor;			cursor_default_spr_spd	= 0;
cursor_grab_spr		= spr_cursor_grab;		cursor_grab_spr_spd		= 0;
cursor_point_spr	= spr_cursor_point;		cursor_point_spr_spd	= 0;
cursor_press_spr	= spr_cursor_press;		cursor_press_spr_spd	= 0.75;
cursor_interact_spr	= spr_cursor_interact;	cursor_interact_spr_spd	= 0.1;
cursor_block_spr	= spr_cursor_block;		cursor_block_spr_spd	= 0;
cursor_intro_skip	= spr_cursor_intro_skip;

//Pickup
pickup_move_spd		= 0.1	;
pickup_scale_spd	= 0.25	;
pickup_hover_offset	= 1		;
pickup_hover_scale	= 1.05	;