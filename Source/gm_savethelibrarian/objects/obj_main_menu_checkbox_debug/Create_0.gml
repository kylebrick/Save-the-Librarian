///@desc Init

event_inherited();

//Functions
function _press_button() {
	audio_play_sound(press_sfx,0,false);
	switch(global.debug_commands) {
		case true:	{global.debug_commands = false; break;}
		case false: {global.debug_commands = true;	break;}
		default:	{								break;}
	}
	pressed	= global.debug_commands;
}