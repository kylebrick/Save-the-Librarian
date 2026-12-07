///@desc scr_change_player_facing()
function scr_change_player_facing(){
	
	if(instance_exists(obj_cursor)) {
		var _x = obj_cursor.x;
		var _y = obj_cursor.y;
	
		if(_x < x)			face_dir = -1;
		else if(_x >= x)	face_dir =  1;
		else				face_dir =  1;
	}
}