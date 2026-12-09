///@desc Debug Commands

//Input
#region

var _key_toggle			= keyboard_check			(vk_shift);
var _key_toggle_rel		= keyboard_check_released	(vk_shift);
var _key_quick_start	= keyboard_check_pressed	(vk_tab);
var _key_game_end		= keyboard_check_pressed	(vk_escape);
var _key_game_restart	= keyboard_check_pressed	(ord("Q"));
var _key_room_restart	= keyboard_check_pressed	(ord("R"));
var _key_txt_dith		= keyboard_check_pressed	(ord("T"));
var _ms_wh_up			= mouse_wheel_up();
var _ms_wh_down			= mouse_wheel_down();

#endregion

//State Machine
switch(global.debug_commands) {			
	case true:  {	
		if(_key_toggle)				_debug_cmd_toggle(1);
		else if(_key_toggle_rel)	_debug_cmd_toggle(0);
		
		if(_key_game_end)			_debug_cmd_game_end();
		if(_key_game_restart)		_debug_cmd_game_restart();
		if(_key_room_restart)		_debug_cmd_room_restart();
		if(_key_txt_dith)			_debug_cmd_txt_dither();
		if(_ms_wh_up)				_debug_cmd_master_vol( 1);
		if(_ms_wh_down)				_debug_cmd_master_vol(-1);
		
		//Room Skip
		if(keyboard_check_pressed(48)) _debug_cmd_quick_start(0);
		if(keyboard_check_pressed(49)) _debug_cmd_quick_start(1);
		if(keyboard_check_pressed(50)) _debug_cmd_quick_start(2);
		if(keyboard_check_pressed(51)) _debug_cmd_quick_start(3);
		if(keyboard_check_pressed(52)) _debug_cmd_quick_start(4);
		if(keyboard_check_pressed(53)) _debug_cmd_quick_start(5);
		break;
	}
	case false: {
		if(_key_toggle)				_debug_cmd_toggle(1);
		else if(_key_toggle_rel)	_debug_cmd_toggle(0);
		
		break;
	}
	default: break;
}

//Functions
#region

function _debug_cmd_toggle(_type)		{ //Toggle Debug Commands
	switch(_type) {
		case 0:		{global.debug_commands = false; break;}
		case 1:		{global.debug_commands = true;	break;}
		default:	{								break;}
	}
	with(obj_main_menu_checkbox_debug) pressed = global.debug_commands;
}
function _debug_cmd_quick_start(_num)	{ //Quick Start -> Character Select
	audio_stop_all(); global.pl_character = noone;
	switch(_num) {
		case 0: { //Puzzle
			global.pl_control_ui = true;
			room_goto(rm_005a_puzzle_thesis);
			break;
		}
		case 1: { //Character Select
			room_goto(rm_003_char_select);
			break;
		}
		case 2: { //Brooke Stacks
			with(obj_director) {
				archie_ives			= true;
				pl_ov_pos_spawn_x	= 312;
				pl_ov_pos_spawn_y	= 168;
				//cam_init_pos_x	= 0;
				//cam_init_pos_y	= 0;
			}
			room_goto(rm_004_level);
			break;
		}
		case 3: { //Cat-A-Logue
			with(obj_director) {
				archie_ives			= true;
				brooke_stacks		= true;
				pl_ov_pos_spawn_x	= 456;
				pl_ov_pos_spawn_y	= 184;
			}
			room_goto(rm_004_level);
			break;
		}
		case 4: { //The Ruler
			break;
		}
		case 5: { //Miss Information
			break;
		}
	}
}
function _debug_cmd_game_end()			{ //End Game
	audio_stop_all();
	game_end();
}
function _debug_cmd_game_restart()		{ //Restart Game
	audio_stop_all();
	game_restart();
}
function _debug_cmd_room_restart()		{ //Restart Room
	audio_stop_all();
	room_restart();
}
function _debug_cmd_txt_dither()		{ //Text Dither
	switch(global.font_dithering) {
		case true:	{global.font_dithering = false; break;}
		case false: {global.font_dithering = true;	break;}
		default:	{								break;}
	}
	with(obj_main_menu_checkbox_dithering) pressed = global.font_dithering;
	audio_play_sound(sfx_button_select,0,false);
}
function _debug_cmd_master_vol(_abs)	{ //Change Volume
	switch(_abs) {
		case 1: {
			if(global.vol_master < 1)	global.vol_master += 0.1;
			break;
		}
		case -1: {
			if(global.vol_master > 0)	global.vol_master -= 0.1;
			break;
		}
		default: break;
	}
}

#endregion

//Unused
#region
/*
if(keyboard_check_pressed		(ord("Y")))		{									//Spawn Cutscene.
	if(!instance_exists(obj_cutscene)) instance_create_layer(global.game_width-36,y,"Macro",obj_cutscene);
}
if(keyboard_check_pressed		(ord("T")))		{									//Spawn Textbox.
		var _lyle		= global.director.char_get_name("lyle_brary")	;
		var _ms_info	= global.director.char_get_name("miss_info" )	;
		scr_create_textbox(_lyle,_ms_info,
			[
				[_ms_info,"Hee hee. So, I guess the textbox is working after all, eh?"],
				[_lyle,"This madness has to end, Miss Information!"],
				[_ms_info,"I agree. Let's see what you're made of, kid."],
			],
			function() {room_goto(rm_005_puzzle);}
		);
}
*/
#endregion