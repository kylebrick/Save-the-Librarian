///@desc Grid & Highlight

//Draw Faint Grid Lines
_draw_grid_lines(grid_w,grid_h,grid_alpha);

//Capture Path -> Determine if Valid
if(scr_obj_ref_check(obj_player_ov,par_tile)) {
	
	//Vars
	#region
	
	var _px		= obj_player_ov.x;
	var _py		= obj_player_ov.y;
	var _cx		= (hover_grid_x*global.grid_size)+(global.grid_size/2);
	var _cy		= (hover_grid_y*global.grid_size)+(global.grid_size/2);
	var _dir	= point_direction(_px,_py,_cx,_cy);
	var _dist	= point_distance (_px,_py,_cx,_cy);
	
	#endregion
	
	//Highlight
	if(global.pl_control_ui) {
		var _off = 8;
		var _wid = 1;
		draw_set_alpha(grid_alpha_cur);
		draw_rectangle_colour(
			_cx-_off,_cy-_off,_cx+_off,_cy+_off,
			grid_col,grid_col,grid_col,grid_col,
			false
		);
		draw_set_alpha(1);
	}
}
   
//Functions
function _draw_grid_lines(_grid_w,_grid_h,_alpha) {
	for(var _i=0;_i<_grid_w;_i++) {
		for(var _n=0;_n<_grid_h;_n++) {
			draw_set_alpha(_alpha);
			draw_sprite(
				spr_tile_grid_transp,0,
				(16*_i)-(global.grid_size/2),
				(16*_n)-(global.grid_size/2)
			);
			draw_set_alpha(1);
		}
	}
}