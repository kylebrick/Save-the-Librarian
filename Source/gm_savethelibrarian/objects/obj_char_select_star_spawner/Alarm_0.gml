///@desc Spawn Star

var _x_min = -16			;
var _x_max = room_width-64	;
var _y_min =  32			;
var _y_max = room_height-32	;
if(instance_number(obj_char_select_star)<star_max) {
	var _ran_x = irandom_range(_x_min,_x_max);
	var _ran_y = irandom_range(_y_min,_y_max);
	instance_create_layer(_ran_x,_ran_y,"Stars",obj_char_select_star);
}
	
if(!alarm[0]) alarm[0] = global.game_spd*random_range(star_del_min,star_del_max);