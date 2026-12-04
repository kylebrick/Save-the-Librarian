///@desc Spawn Star

var _x = random_range(18,220);
var _y = random_range(8,124);
instance_create_depth(_x,_y,depth+44,obj_main_menu_star);

var _del = random_range(2,4);
if(!alarm[0]) alarm[0] = global.game_spd*star_del+(_del);