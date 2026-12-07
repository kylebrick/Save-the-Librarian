///@desc Init

star_max		= 10;
star_del_min	= 0.05;
star_del_max	= 0.25;

if(!alarm[0]) alarm[0] = global.game_spd*random_range(star_del_min,star_del_max);