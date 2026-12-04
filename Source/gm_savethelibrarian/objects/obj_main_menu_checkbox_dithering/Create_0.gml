///@desc Init

event_inherited();

pressed = true;

//Functions
function _press_button() {
	audio_play_sound(press_sfx,0,false);
	switch(global.font_dithering) {
		case true:	{global.font_dithering = false; break;}
		case false: {global.font_dithering = true;	break;}
		default:	{								break;}
	}
	pressed	= global.font_dithering;
}