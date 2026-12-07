///@desc Global Vars
///Oversees the entire macro suite.
///Contains reference list of objects. Check here if errors are thrown.

global.grid					= obj_grid										;
global.debug				= obj_debug										;
global.camera				= obj_camera									;
global.maestro				= obj_maestro									;
global.textbox				= obj_textbox									;
	global.director				= obj_director									;
global.resolution			= obj_resolution								;
global.collision_map		= obj_trigger_map								;

global.game_width			= 256											;
global.game_height			= 144											;
global.grid_size			= 16											;
global.game_spd				= game_get_speed(gamespeed_fps)					;

enum players {lyle_brary, paige_turner, buck_wyrm}							;
global.pl_character			= noone											;
global.pl_control_ov		= true											;
global.pl_control_ui		= true											;

global.pickup				= noone											;
global.cursor				= obj_cursor									;

global.font_main			= font_add_sprite(fnt_main,			32,true,1)	;
global.font_main_dith		= font_add_sprite(fnt_main_dith,	32,true,1)	;
global.font_default			= font_add_sprite(fnt_default,		32,true,1)	;
global.font_default_dith	= font_add_sprite(fnt_default_dith,	32,true,1)	;

global.debug_commands		= false;
global.font_dithering		= true;

draw_set_font		(global.font_default_dith)								;
display_set_gui_size(global.game_width,global.game_height)					;
window_set_cursor(cr_none)													;
scr_macro_suite()															;
randomise()																	;