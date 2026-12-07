///@desc Activate

if(awake) {
	x				= lerp(x,x_to,move_spd);
	y				= lerp(y,y_to,move_spd);
	image_xscale	= lerp(image_xscale,scale_x_to,scale_spd);
	image_yscale	= lerp(image_yscale,scale_y_to,scale_spd);
	
	if(place_meeting(x,y,obj_cursor)) {
		x				= lerp(x,x_to,	move_spd*2);
		y				= lerp(y,y_to-1,move_spd*2);
		image_xscale	= lerp(image_xscale,hover_scale,scale_spd);
		image_yscale	= lerp(image_yscale,hover_scale,scale_spd);
	}
	else {
		var _hover_spd	= move_spd*1.5;
		x				= lerp(x,x_to,_hover_spd);
		y				= lerp(y,y_to,_hover_spd);
		image_xscale	= lerp(image_xscale,1,scale_spd);
		image_yscale	= lerp(image_yscale,1,scale_spd);
	}
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,c_white,image_alpha);
}

//Functions
function _press_button() {
	switch(player_selected) {
		case 0:	{
			with(obj_char_select_player_paige)	image_index = 0;
			with(obj_char_select_player_wyrm)	image_index = 0;
			if(global.pl_character != players.lyle_brary) {
				global.pl_character = players.lyle_brary;
				with(obj_char_select_player_lyle) {
					image_index = 1;
					audio_stop_sound(speech_sfx);
					audio_play_sound(speech_sfx,0,false);
				}
			}
			else {
				audio_play_sound(sfx_deselect,0,false);
				with(obj_char_select_player_lyle) image_index = 0;
				global.pl_character = noone;
			}
			break;
		}
		case 1:	{
			with(obj_char_select_player_lyle)	image_index = 0;
			with(obj_char_select_player_wyrm)	image_index = 0;
			if(global.pl_character != players.paige_turner) {
				global.pl_character = players.paige_turner;
				with(obj_char_select_player_paige) {
					image_index = 1;
					audio_stop_sound(speech_sfx);
					audio_play_sound(speech_sfx,0,false);
				}
			}
			else {
				audio_play_sound(sfx_deselect,0,false);
				with(obj_char_select_player_paige) image_index = 0;
				global.pl_character = noone;
			}
			break;
		}
		case 2:	{
			with(obj_char_select_player_lyle)	image_index = 0;
			with(obj_char_select_player_paige)	image_index = 0;
			if(global.pl_character != players.buck_wyrm) {
				global.pl_character = players.buck_wyrm;
				with(obj_char_select_player_wyrm) {
					image_index = 1;
					audio_stop_sound(speech_sfx);
					audio_play_sound(speech_sfx,0,false);
				}
			}
			else {
				audio_play_sound(sfx_deselect,0,false);
				with(obj_char_select_player_wyrm) image_index = 0;
				global.pl_character = noone;
			}
			break;
		}
		default: break;
	}
}