/// @desc Places, Please!

switch(room) {
	case rm_000_startup: {
		
		//Transition Once Loaded
		/*
		with(obj_maestro) {
			if	(audio_group_is_loaded(audiogroup_music)) &&
				(audio_group_is_loaded(audiogroup_sfx)) {
					room_goto(rm_001_main_menu);
					break;
			}
			else room_goto(rm_001_main_menu); //Debug
		}
		break;
		*/
	}
	case rm_002_main_menu: {
		
		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(aud_group_music)) {
				if(!audio_is_playing(mus_main_menu)) audio_play_sound(mus_main_menu,0,true);
			}
		}		
	}
	case rm_004_level: {
		
		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}
		
		//Camera Init Position
		with(obj_camera) {
			x_pos = other.room_init_pos_x;
			y_pos = other.room_init_pos_y;
			camera_set_view_pos(cam,x_pos-(cam_w/2),y_pos-(cam_h/2));
		}
	}
}

/*
switch(room)
{
	case rm_001_intro: 
	{
		//intro cutscene
		if(!instance_exists(obj_cutscene)) && (!intro_cutscene)
		{
			scr_create_cutscene(scr_scene_001_prelude(t_scene_info));
			intro_cutscene = true;
		}
		else if(intro_cutscene)
		{
			//persistent checks
				//reset camera
				with(obj_intro_camera)
				{
					cam_x = 80; cam_y = 767; 
					intro_end = true;					
				}
				//activate chest
				with(obj_chest)
				{
					image_index = image_number;
					once_through = true;
					textbox_check = true;
					activated = true;
				}
				//destroy objects
				instance_destroy(obj_intro_darkroom);
				instance_destroy(obj_lockedgate);
				instance_destroy(inst_16360E82);
				//reset warp intro
				obj_warp.intro = false;
		}
		break;
	}
	case rm_002_dreamcatcher:
	{
		//intro cutscene
		if(!instance_exists(obj_cutscene)) && (!surprise_cutscene)
		{
			scr_create_cutscene(scr_scene_002_dreamcatcher(t_scene_info));
			surprise_cutscene = true;
		}
		else if(intro_cutscene)
		{
		}
		break;	
	}
	default: break;
}