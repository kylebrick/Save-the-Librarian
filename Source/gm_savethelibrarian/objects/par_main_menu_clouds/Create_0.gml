///@desc Init

//Spawn Clouds
var _cl_l_0 = instance_create_depth(0,0,depth-4,obj_main_menu_clouds); _cl_l_0.sprite_index = spr_main_menu_clouds_l_0;
var _cl_l_1 = instance_create_depth(0,0,depth-3,obj_main_menu_clouds); _cl_l_1.sprite_index = spr_main_menu_clouds_l_1;
var _cl_l_2 = instance_create_depth(0,0,depth-2,obj_main_menu_clouds); _cl_l_2.sprite_index = spr_main_menu_clouds_l_2;
var _cl_l_3 = instance_create_depth(0,0,depth-1,obj_main_menu_clouds); _cl_l_3.sprite_index = spr_main_menu_clouds_l_3;
var _cl_l_4 = instance_create_depth(0,0,depth-0,obj_main_menu_clouds); _cl_l_4.sprite_index = spr_main_menu_clouds_l_4;
var _cl_r_0 = instance_create_depth(0,0,depth-4,obj_main_menu_clouds); _cl_r_0.sprite_index = spr_main_menu_clouds_r_0;
var _cl_r_1 = instance_create_depth(0,0,depth-3,obj_main_menu_clouds); _cl_r_1.sprite_index = spr_main_menu_clouds_r_1;
var _cl_r_2 = instance_create_depth(0,0,depth-2,obj_main_menu_clouds); _cl_r_2.sprite_index = spr_main_menu_clouds_r_2;
var _cl_r_3 = instance_create_depth(0,0,depth-1,obj_main_menu_clouds); _cl_r_3.sprite_index = spr_main_menu_clouds_r_3;
var _cl_r_4 = instance_create_depth(0,0,depth-0,obj_main_menu_clouds); _cl_r_4.sprite_index = spr_main_menu_clouds_r_4;

//Stars
star_del = 1;
alarm[0] = global.game_spd*star_del;