///@desc Init

event_inherited();
x_to = xstart+move_off;

function _press_button() {
	
	//Start Game
	if(!instance_exists(obj_transition)) {
		
		audio_stop_all();
		audio_play_sound(sfx_button_select,0,false);
		
		var _trans			= instance_create_layer(-44,-44,"UI",obj_transition);
			_trans.room_to	= rm_001_intro_cutscene;
	}
}