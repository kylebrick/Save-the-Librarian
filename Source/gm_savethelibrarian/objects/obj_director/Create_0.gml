/// @desc Init

//Cast Registry
#region

cast		= {};
cast_pl		= "";

function char_register(_name,_font,_voice,_portrait) {
			cast[$ _name] = new character(_name,_font,_voice,_portrait);
	return	cast[$ _name];
}
function char_get_name(_name) {return cast[$ _name];}

//Ex: obj_npc_lucy -> create event -> global.director.char_get_name("lucy").inst = id;

//Cast List
char_register("test",			global.font_default,sfx_msg,spr_test_portrait				);
char_register("lyle_brary",		global.font_default,sfx_msg,spr_player_lyle_portr_idle		);
char_register("paige_turner",	global.font_default,sfx_msg,spr_player_paige_portr_idle		);
char_register("buck_wyrm",		global.font_default,sfx_msg,spr_player_wyrm_portr_idle		);
char_register("archie_ives",	global.font_default,sfx_msg,spr_npc_archie_portr_idle		);
char_register("brooke_stacks",	global.font_default,sfx_msg,spr_npc_brooke_portr_idle		);
char_register("cat_a_logue",	global.font_default,sfx_msg,spr_npc_catalogue_portr_idle	);
char_register("the_ruler",		global.font_default,sfx_msg,spr_npc_ruler_portr_idle		);
char_register("miss_info",		global.font_default,sfx_msg,spr_npc_miss_info_portr_idle	);

#endregion

//Positions
cam_init_pos_x		= 180;
cam_init_pos_y		= 180;
pl_ov_pos_spawn_x	= 136;
pl_ov_pos_spawn_y	= 168;

//Cutscenes
archie_ives			= false;
brooke_puzzle		= false; brooke_puzzle_return_dialogue		= false;
catalogue_puzzle	= false; catalogue_puzzle_return_dialogue	= false;
ruler_puzzle		= false;
miss_info_puzzle	= false;