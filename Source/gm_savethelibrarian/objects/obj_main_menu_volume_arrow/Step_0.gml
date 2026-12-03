///@desc Clicked -> Incr/Decr.

//Functions
function _press_button() {
	audio_play_sound(press_sfx,0,false);
	
	if(vol_bar != noone) {
		scale_x = select_scale_x;
		scale_y = select_scale_y;
		with(vol_bar) {
			switch(other.facing) {
				case  1: { //Right
					if(marker_pos < marker_pos_max) marker_pos++;
					var _vol = marker_pos/(marker_pos_max-marker_pos_min);
					_adjust_volume(_vol);
					break;
				}
				case -1: { //Left
					if(marker_pos > marker_pos_min) marker_pos--;
					var _vol = marker_pos/(marker_pos_max-marker_pos_min);
					_adjust_volume(_vol);
					break;
				}
				default: break;
			}
				
		}
	}		
}
function _adjust_volume(_vol) {
	switch(object_index) {
		case obj_main_menu_volume_master: {
			global.vol_master = _vol;
			break;
		}
		case obj_main_menu_volume_music: {
			global.vol_music = _vol;
			break;
		}
		case obj_main_menu_volume_sfx: {
			global.vol_sfx = _vol;
			break;
		}
		default: break;
	}
}