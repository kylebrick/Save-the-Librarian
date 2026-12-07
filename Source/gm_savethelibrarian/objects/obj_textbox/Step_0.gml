///@desc Type & Update Text

if(char == undefined) exit;

//Type
if(!pause) && (counter < str_len) {
	counter += txt_spd;
	if((counter mod 4) == 0) audio_play_sound(char.voice,10,false);
	switch(string_char_at(txt_wrap,counter)) {
		case ",": {pause = true; alarm[0] = pause_time_comma;		break;}
		case ".": {pause = true; alarm[0] = pause_time_period;		break;}
		case "!": {pause = true; alarm[0] = pause_time_exclaim;		break;}
		case "?": {pause = true; alarm[0] = pause_time_question;	break;}
		default:  {													break;}
	}
}
//Interact
if	(keyboard_check_pressed(key_interact) ||
	(mouse_check_button_pressed(mb_left))) {
		if(counter<str_len)	counter = str_len;	//Skip to end of line.
		else {
			if(!_dialogue_line_load(dialogue_line+1)) {
				global.pl_control_ov = true;						//Return player control.
				global.pl_control_ui = true;						//Return player control.
				if(is_method(dialogue_end_scr)) dialogue_end_scr();	//If detected -> run end script.
				instance_destroy();									//Read line -> destroy.
			}
		}
}