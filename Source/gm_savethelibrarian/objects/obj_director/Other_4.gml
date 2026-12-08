/// @desc Places, Please!

switch(room) {
	case rm_000_startup:			{
		
		//Prepare Init Load
		with(obj_startup) load_ready = true;
		break;
	}
	case rm_001_main_menu:			{
		
		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				audio_stop_all();
				if(!audio_is_playing(mus_main_menu_v2)) audio_play_sound(mus_main_menu_v2,0,true);
			}
		}
		break;
	}
	case rm_002_intro_cutscene:		{
		
		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				audio_stop_all();
				if(!audio_is_playing(mus_intro)) audio_play_sound(mus_intro,0,false);
			}
		}
		break;
	}
	case rm_004_level:				{

		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				audio_stop_all();
				if(!audio_is_playing(mus_library)) audio_play_sound(mus_library,0,true);
			}
		}
		
		//Dialogue
		if(archie_ives)			{
			//Destroy Barriers
			instance_destroy(inst_207DB207);
			instance_destroy(inst_6FE6250);
			instance_destroy(inst_284FF2AB);
			instance_destroy(inst_4CCF1015);
			instance_destroy(inst_56456543);
			instance_destroy(inst_9229A0B);
			
			//Destroy Triggers
			instance_destroy(inst_47957D95);
			instance_destroy(inst_7F83F876);
		}
		if(brooke_puzzle)		{
			if(!brooke_puzzle_return_dialogue) {brooke_puzzle_return_dialogue = true;
				switch(obj_player_ov.sprite_index) {
					case spr_player_lyle_ov:	{scr_dialogue_lyle_brooke_02 ();	break;}
					case spr_player_paige_ov:	{scr_dialogue_paige_brooke_02();	break;}
					case spr_player_wyrm_ov:	{scr_dialogue_wyrm_brooke_02 ();	break;}
				}
			}
			
			//Destroy Barriers
			instance_destroy(inst_525AE4FB);
			instance_destroy(inst_66CFB39);
			instance_destroy(inst_78B59316);
			instance_destroy(inst_7E6109A0);
			instance_destroy(inst_1F1A9838);
			instance_destroy(inst_5FF36960);
			
			//Destroy Triggers
			instance_destroy(inst_4C1C5CF4);
		}
		if(catalogue_puzzle)	{catalogue_puzzle	= false;
			if(!catalogue_puzzle_return_dialogue) {catalogue_puzzle_return_dialogue = true;
				switch(obj_player_ov.sprite_index) {
					case spr_player_lyle_ov:	{scr_dialogue_lyle_catalogue_02 ();	break;}
					case spr_player_paige_ov:	{scr_dialogue_paige_catalogue_02();	break;}
					case spr_player_wyrm_ov:	{scr_dialogue_wyrm_catalogue_02 ();	break;}
				}
			}
			
			//Destroy Barriers
			instance_destroy(inst_525AE4FB);
			instance_destroy(inst_66CFB39);
			instance_destroy(inst_78B59316);
			instance_destroy(inst_7E6109A0);
			instance_destroy(inst_1F1A9838);
			instance_destroy(inst_5FF36960);
			
			//Destroy Triggers
			instance_destroy(inst_53F98010);
			instance_destroy(inst_28D54F9);
		}
		if(brooke_puzzle)		{brooke_puzzle		= false;
			switch(obj_player_ov.sprite_index) {
				case spr_player_lyle_ov:	{scr_dialogue_lyle_brooke_01 ();	break;}
				case spr_player_paige_ov:	{scr_dialogue_paige_brooke_01();	break;}
				case spr_player_wyrm_ov:	{scr_dialogue_wyrm_brooke_01 ();	break;}
			}
		}
		if(brooke_puzzle)		{brooke_puzzle		= false;
			switch(obj_player_ov.sprite_index) {
				case spr_player_lyle_ov:	{scr_dialogue_lyle_brooke_01 ();	break;}
				case spr_player_paige_ov:	{scr_dialogue_paige_brooke_01();	break;}
				case spr_player_wyrm_ov:	{scr_dialogue_wyrm_brooke_01 ();	break;}
			}
		}
			
		//Player Init Position
		with(obj_player_ov) {
			x = other.pl_ov_pos_spawn_x;
			y = other.pl_ov_pos_spawn_y;
		}

		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}
		
		//Camera Init Position
		with(obj_camera) {
			x_pos = other.cam_init_pos_x;
			y_pos = other.cam_init_pos_y;
			camera_set_view_pos(cam,x_pos-(cam_w/2),y_pos-(cam_h/2));
		}
		break;
	}
	case rm_005a_puzzle_brooke:		{

		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}

		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				if(!audio_is_playing(mus_puzzle)) audio_play_sound(mus_puzzle,0,true);
			}
		}
		break;
	}
	case rm_005b_puzzle_catalogue:	{

		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}

		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				if(!audio_is_playing(mus_puzzle)) audio_play_sound(mus_puzzle,0,true);
			}
		}
		break;
	}
	case rm_005c_puzzle_ruler:		{

		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}

		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				if(!audio_is_playing(mus_puzzle)) audio_play_sound(mus_puzzle,0,true);
			}
		}
		break;
	}
	case rm_005d_puzzle_miss_info:	{

		//Cursor Init Position
		with(obj_cursor) {
			x = mouse_x+obj_camera.x_pos;
			y = mouse_y+obj_camera.y_pos;
		}

		//Room Music
		with(obj_maestro) {
			if(audio_group_is_loaded(audiogroup_music)) {
				if(!audio_is_playing(mus_miss_info)) audio_play_sound(mus_miss_info,0,true);
			}
		}
		break;
	}
	default:						{
		break;
	}
}