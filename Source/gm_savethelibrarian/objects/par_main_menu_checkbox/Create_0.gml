///@desc Init

x_to				= xstart ;
y_to				= ystart ;
move_pos_offset		= 144	 ;
txt_x_offset		= 0		 ;
txt_y_offset		= 16	 ;
move_spd			= 0.2	 ;
del_min				= 0.15	 ;
del_max				= 0.25	 ;

spr_width			= sprite_get_width (sprite_index);
spr_height			= sprite_get_height(sprite_index);

title				= "Empty";
state				= 0		 ;
pressed				= false	 ;

scale_x_to			= 1;
scale_y_to			= 1;
scale_x				= image_xscale;
scale_y				= image_yscale;
hover_scale_x		= scale_x*1.25;
hover_scale_y		= scale_y*1.25;
select_scale_x		= scale_x*0.75;
select_scale_y		= scale_y*0.75;
scale_spd			= 0.35;

press_spd			= 0.75;
press_sfx			= sfx_button_select;

image_speed			= 0;