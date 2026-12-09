///@desc Self

//Draw
#region

draw_sprite_ext(
	sprite_index,image_index,
	x-camera_get_view_x(view_camera[0]),
	y-camera_get_view_y(view_camera[0]),
	x_scale,y_scale,image_angle,c_white,alpha
);

#endregion

//Type
if(global.pl_control_ui) {
	switch(type) {
		case 0:  {					break;}
		case 1:  {_state_default();	break;}
		case 2:  {_state_grid();	break;}
		case 3:  {_state_puzzle();	break;}
		default: {					break;}
	}
}
else {
	sprite_index	= cursor_default_spr;
	image_speed		= cursor_default_spr_spd;
	if(alpha > 0) alpha -= alpha_spd;		
}

//Functions
#region

function _state_default()	{

	//Intro Skip
	if		(room == rm_001_main_menu)		{
		if(!pressing) {
			if(_touching_button()) {
				_alpha_incr(); _scale_incr();
				sprite_index	= cursor_point_spr;
				image_speed		= cursor_point_spr_spd;
			
				if(can_press) {
					if(mouse_check_button_pressed(mb_left)) {
						button		= instance_nearest(x,y,par_button);
						pressing	= true;
						can_press	= false;
					}
				}
			}
			else {
				if(game_start) {	//Game Start
					if(alpha > 0) alpha -= alpha_spd_fade_out;
					sprite_index	= cursor_default_spr;
					image_index		= 0;
				}
				else {				//Init Appear	
					if(alpha < alpha_min) alpha += alpha_spd;
					_alpha_decr(); _scale_decr();
					sprite_index	= cursor_default_spr;
					image_index		= 0;
				}
			}
		}
		else {
			sprite_index = cursor_press_spr;
			if(image_index >= 1) && (image_index < 2) {
				if(!pressed) {
					with(button) _press_button();
					pressed = true;
				}
			}
			else if(image_index >= image_number-1) {
				image_index = image_number-1;
				image_speed	= 0;
			
				button	 = noone;
				pressing = false;
				if(!alarm[0]) alarm[0] = global.game_spd*press_delay;
			}
			else image_speed = cursor_press_spr_spd;
		}		
	}
	else if	(room == rm_002_intro_cutscene) {
		image_speed		= 0;
		sprite_index	= cursor_intro_skip;
		if(!skip_cutscene) {
			if(mouse_check_button(mb_left)) {
				skip_counter += skip_counter_spd;
			
				var _mult = skip_counter_mult;
				if		(skip_counter >  (_mult*0)) && (skip_counter < (_mult*1)) {image_index = 1; alpha = 0.25;		}
				else if (skip_counter >= (_mult*1)) && (skip_counter < (_mult*2)) {image_index = 2; alpha = 0.50;		}
				else if (skip_counter >= (_mult*2)) && (skip_counter < (_mult*3)) {image_index = 3; alpha = 0.75;		}
				else if (skip_counter >= (_mult*3)) && (skip_counter < (_mult*4)) {image_index = 4; alpha = 1.00;		}
				else if (skip_counter >= (_mult*4)) && (skip_counter < (_mult*5)) {image_index = 5;
					skip_cutscene = true;
					
					audio_stop_all(); audio_play_sound(sfx_button_select,0,false);
					if(!alarm[1]) alarm[1] = global.game_spd*0.5;
				}
			}
			else if(mouse_check_button_released(mb_left)) {skip_counter = 0; image_index = 0;}
		}
		else {
			image_index = 5;
			x_scale_to	= pickup_hover_scale;
			y_scale_to	= pickup_hover_scale;
		}
	}
	else {
		if(!pressing) {
			if(_touching_button()) {
				_alpha_incr(); _scale_incr();
				sprite_index	= cursor_point_spr;
				image_speed		= cursor_point_spr_spd;
			
				if(can_press) {
					if(mouse_check_button_pressed(mb_left)) {
						button		= instance_nearest(x,y,par_button);
						pressing	= true;
						can_press	= false;
					}
				}
			}
			else {
				//Init Appear
				if(alpha < alpha_min) alpha += alpha_spd;
				_alpha_decr(); _scale_decr();
				sprite_index	= cursor_default_spr;
				image_index		= 0;
			}
		}
		else {
			sprite_index = cursor_press_spr;
			if(image_index >= 1) && (image_index < 2) {
				if(!pressed) {
					with(button) _press_button();
					pressed = true;
				}
			}
			else if(image_index >= image_number-1) {
				image_index = image_number-1;
				image_speed	= 0;
			
				button	 = noone;
				pressing = false;
				if(!alarm[0]) alarm[0] = global.game_spd*press_delay;
			}
			else image_speed = cursor_press_spr_spd;
		}			
	}
}
function _state_grid()		{

	if(_touching_tile()) {
		
		
		var _inst = instance_place(x,y,par_tile);
		if(_inst != noone) {
			switch(_inst.object_index) {
				case obj_tile_move: {
					_alpha_incr(); _scale_incr();
					sprite_index	= cursor_point_spr;
					image_speed		= cursor_point_spr_spd;
					break;	
				}
				case obj_tile_col: {
					_alpha_decr(); _scale_decr();
					sprite_index	= cursor_block_spr;
					image_speed		= cursor_block_spr_spd;
					break;	
				}
				case obj_tile_interact: {
					_alpha_incr(); _scale_incr();
					sprite_index	= cursor_interact_spr;
					image_speed		= cursor_interact_spr_spd;
					break;	
				}
				default: {
					_alpha_decr(); _scale_decr();
					sprite_index	= cursor_default_spr;
					image_speed		= cursor_default_spr_spd;
					break;
				}
			}
		}
	}
	else {
		//Init Appear
		if(alpha < alpha_min) alpha += alpha_spd;
		_alpha_decr();
		_scale_decr();
		sprite_index	= cursor_default_spr;
		image_index		= 0;
	}
}
function _state_puzzle()	{
	sprite_index = cursor_default_spr;
	image_index	 = 0;
	
	//Not holding any pickup object
	if(global.pickup == noone) {
		if		(!_touching_pickup()) { //Idle
			//Init Appear
			if(alpha < alpha_min) alpha += alpha_spd;
			_alpha_decr();
			_scale_decr();
		}
		else if	( _touching_pickup()) { //Hovering
			_alpha_incr();
			_scale_incr();
			if(mouse_check_button(mb_left)) {
				global.pickup = instance_nearest(x_pos,y_pos,par_pickup);
				with(global.pickup) {
					depth = other.depth+1;
					if(snap_node != noone) {
						snap_node.occupant	= noone;
						snap_node			= noone;
					}
					play_sfx();
				}
			}
		}
	}
	//Currently holding a pickup object
	else if(global.pickup != noone) {	//Holding
		_alpha_incr(); _scale_incr();
		sprite_index = spr_cursor_grab;
		if(mouse_check_button_released(mb_left)) {
			with(global.pickup) snap_attempt();
			global.pickup = noone;
			sprite_index = spr_cursor;
		}
	}
}

	//Misc. Func.
	#region
	function _alpha_incr()			{
		if(alpha < alpha_max) alpha += alpha_spd;
	}
	function _alpha_decr()			{
		if(alpha > alpha_min) alpha -= alpha_spd;
	}
	function _scale_incr()			{
		if(x_scale < scale_max) x_scale += scale_spd;
		if(y_scale < scale_max) y_scale += scale_spd;
	}
	function _scale_decr()			{
		if(x_scale > scale_min) x_scale -= scale_spd;
		if(y_scale > scale_min) y_scale -= scale_spd;
	}
	function _touching_pickup()		{
		if(place_meeting(x,y,par_pickup))	return true;
		else								return false;
	}
	function _touching_button()		{		
		if	(place_meeting(x,y,par_button))	return true;
		else								return false;		
	}
	function _touching_tile()		{		
		if	(instance_place(x,y,par_tile))	return true;
		else								return false;		
	}
	#endregion

#endregion