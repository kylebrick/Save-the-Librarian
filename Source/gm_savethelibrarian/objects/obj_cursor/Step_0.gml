///@desc Handle Input

//State-Machine
if(global.pl_control_ui) {
	switch(room) {
		case rm_000_startup:			{type = 0;
			_move_cursor_to_mouse();
			break;
		}
		case rm_001_main_menu:			{type = 1;
			if(!pressing) _move_cursor_to_mouse();
			break;
		}
		case rm_002_intro_cutscene:		{type = 1;
			_move_cursor_to_mouse();
			break;
		}
		case rm_003_char_select:		{type = 1;
			_move_cursor_to_mouse(); 
			break;
		}
		case rm_004_level:				{type = 2;
			_move_cursor_to_mouse();
			_grid_cursor_input();
			break;
		}
		case rm_005a_puzzle_brooke:		{type = 3;
			_move_cursor_to_mouse();
			break;			
		}
		case rm_005b_puzzle_catalogue:	{type = 3;
			_move_cursor_to_mouse();
			break;			
		}
		case rm_005c_puzzle_ruler:		{type = 3;
			_move_cursor_to_mouse();
			break;			
		}
		case rm_005d_puzzle_miss_info:	{type = 3;
			_move_cursor_to_mouse();
			break;
		}
	}
}
else {
	x_pos	= lerp(x_pos,x_to,move_spd)	;
	y_pos	= lerp(y_pos,y_to,move_spd)	;
	x		= x_pos						;
	y		= y_pos						;
}

//Functions
#region

function _move_cursor_to_mouse() {
	x_to	= mouse_x					;
	y_to	= mouse_y					;
	x_pos	= lerp(x_pos,x_to,move_spd)	;
	y_pos	= lerp(y_pos,y_to,move_spd)	;
	x		= x_pos						;
	y		= y_pos						;
}
function _grid_cursor_input() {
	if(scr_obj_ref_check(obj_player_ov,obj_grid)) {
		if(place_meeting(x,y,par_tile)) {
			var _inst = instance_position(x,y,par_tile);
			if(_inst != noone) {
				switch(_inst.object_index) {
					case obj_tile_move:		{_move_tile(_inst);		break;}
					case obj_tile_interact: {_interact_tile(_inst);	break;}
					case obj_tile_col:		{_col_tile();			break;}
					default:				{_col_tile();			break;}
				}
			}
		}
	}
}
function _move_tile(_tile)		{
	if(!collision_line(x,y,obj_player_ov.x,obj_player_ov.y,obj_barrier,false,true)) {
		with(obj_grid) {grid_col = c_lime; grid_alpha_cur = 0.75;}
		if(mouse_check_button_pressed(mb_left)) {
				
			//Direction
			with(obj_player_ov) scr_change_player_facing();
				
			//Spawn Position Marker
			instance_create_depth(
				_tile.x,_tile.y,
				obj_player_ov.depth+1,
				obj_pos_marker
			);
		}
	}
}
function _interact_tile(_tile)	{
	with(obj_grid) {grid_col = c_aqua; grid_alpha_cur = 0.75;}
	if(mouse_check_button_pressed(mb_left)) {
		
		if(!collision_line(x,y,obj_player_ov.x,obj_player_ov.y,obj_barrier,false,true)) {		
			with(obj_player_ov) scr_change_player_facing();
		
			//Direction
			var _spawn	= 0;
			var _dir	= point_direction(x,y,obj_player_ov.x,obj_player_ov.y);
			if		(_dir >= 45	 ) && (_dir <  135)  _spawn = 1;
			else if	(_dir >= 135 ) && (_dir <  225)  _spawn = 2;
			else if	(_dir >= 225 ) && (_dir <  315)  _spawn = 3;
			else if	((_dir >= 315) && (_dir <= 360)) ||
					((_dir >= 0	 ) && (_dir <  45 )) _spawn = 0;
					
			//Spawn Position Marker
			var _spawn_offset = 16;
			switch(_spawn) {
				case 0: { //Right
					instance_create_depth(_tile.x+_spawn_offset,_tile.y,obj_player_ov.depth+1,obj_pos_marker);
					break;	
				}
				case 1: { //Up
					instance_create_depth(_tile.x,_tile.y-_spawn_offset,obj_player_ov.depth+1,obj_pos_marker);
					break;	
				}
				case 2: { //Left
					instance_create_depth(_tile.x-_spawn_offset,_tile.y,obj_player_ov.depth+1,obj_pos_marker);
					break;	
				}
				case 3: { //Down
					instance_create_depth(_tile.x,_tile.y+_spawn_offset,obj_player_ov.depth+1,obj_pos_marker);
					break;	
				}
			}
				
			//Activate Nearby Trigger
			if(instance_nearest(x,y,obj_tile_trigger)) {
				var _trig = instance_nearest(x,y,obj_tile_trigger);
				with(_trig) _trigger();
			}
		}
	}
}
function _col_tile() {
	with(obj_grid) {grid_col = c_red; grid_alpha_cur = grid_alpha_cur_orig;}
}
	
#endregion