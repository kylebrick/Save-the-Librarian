///@desc Init

//Movement
x_to		= x;
y_to		= y;
move_spd	= 0.2;		//How fast do we zip from point-to-point.
move_thresh = 0.1;		//At what range do we come to a stop?
moving		= false;	//Are we moving?
contr_type	= 0;		//Keyboard/Mouse

face_dir	= 1;
image_speed = 0;

//Sprite
switch(global.pl_character) {
	case players.lyle_brary:	{sprite_index = spr_player_lyle_ov;		with(obj_director) {cast_pl = "lyle_brary";		} break;}
	case players.paige_turner:	{sprite_index = spr_player_paige_ov;	with(obj_director) {cast_pl = "paige_turner";	} break;}
	case players.buck_wyrm:		{sprite_index = spr_player_wyrm_ov;		with(obj_director) {cast_pl = "buck_wyrm";		} break;}
}

//Interact
//if(!instance_exists(obj_interact)) instance_create_layer(x,y,"Interact",obj_interact);