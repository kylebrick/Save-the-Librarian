///@desc Debug Commands

//Input
#region

var _key_toggle			= keyboard_check_pressed(192);
var _key_quick_start	= keyboard_check_pressed(vk_tab);
var _key_game_end		= keyboard_check_pressed(vk_escape);
var _key_game_restart	= keyboard_check_pressed(ord("Q"));
var _key_room_restart	= keyboard_check_pressed(ord("R"));
var _key_txt_dith		= keyboard_check_pressed(ord("T"));
var _ms_wh_up			= mouse_wheel_up();
var _ms_wh_down			= mouse_wheel_down();

#endregion

//State Machine
switch(global.debug_commands) {			
	case true:  {	
		if(_key_toggle)			_debug_cmd_toggle();
		if(_key_quick_start)	_debug_cmd_quick_start();
		if(_key_game_end)		_debug_cmd_game_end();
		if(_key_game_restart)	_debug_cmd_game_restart();
		if(_key_room_restart)	_debug_cmd_room_restart();
		if(_key_txt_dith)		_debug_cmd_txt_dither();
		if(_ms_wh_up)			_debug_cmd_master_vol( 1);
		if(_ms_wh_down)			_debug_cmd_master_vol(-1);
		break;
	}
	case false: {
		if(_key_toggle)			_debug_cmd_toggle();
		break;
	}
	default: break;
}

//Functions
#region

function _debug_cmd_toggle()			{ //Toggle Debug Commands
	switch(global.debug_commands) {
		case true:	{global.debug_commands = false; break;}
		case false: {global.debug_commands = true;	break;}
		default:	{								break;}
	}
	with(obj_main_menu_checkbox_debug) pressed = global.debug_commands;
	audio_play_sound(sfx_button_select,0,false);
}
function _debug_cmd_quick_start()		{ //Quick Start -> Character Select
	audio_stop_all();
	global.pl_character = noone;
	room_goto(rm_003_char_select);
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