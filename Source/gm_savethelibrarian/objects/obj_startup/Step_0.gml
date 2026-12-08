///@desc State

switch(state) {
	case 0: {
		if(alpha < 1)	alpha += alpha_spd;
		else			state = 1;
		break;
	}
	case 1: {
		if(alpha > 0)	alpha -= alpha_spd;
		else			state = 0;
		break;	
	}
	default: break;
}

if(load_ready) && (!keyboard_check(vk_shift)) {
	if(keyboard_check_pressed(vk_anykey)) {
		if	(instance_exists(obj_macro))				&&
			(instance_exists(obj_camera))				&&
			(instance_exists(obj_director))				&&
			(instance_exists(obj_maestro))				&&
			(audio_group_is_loaded(audiogroup_default)) &&
			(audio_group_is_loaded(audiogroup_music))	&&
			(audio_group_is_loaded(audiogroup_sfx)) {
				room_goto_next();
		}
	}
}