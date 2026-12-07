///@desc Init

event_inherited();
x_to = xstart+move_off;

function _press_button() {
	
	//Start Game
	if(!instance_exists(obj_transition)) {
		
		with(par_main_menu_button)	state		= 2;
		with(obj_cursor)			game_start	= true;
		
		audio_stop_all();
		audio_play_sound(sfx_button_select,0,false);
		
		var _trans			= instance_create_layer(-44,-44,"UI",obj_transition);
			_trans.room_to	= rm_002_intro_cutscene;
	}
}