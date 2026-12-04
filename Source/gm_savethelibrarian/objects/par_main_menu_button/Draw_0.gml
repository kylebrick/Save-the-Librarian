///@desc Activate

if(awake) {
	switch(state) {
		case 0: { //Default Position
			x				= lerp(x,x_to,move_spd);
			y				= lerp(y,y_to,move_spd);
			image_xscale	= lerp(image_xscale,scale_x_to,scale_spd);
			image_yscale	= lerp(image_yscale,scale_y_to,scale_spd);
	
			if(place_meeting(x,y,obj_cursor)) {
				if(!sfx_once) {sfx_once = true;
					audio_play_sound(sfx_button_hover,0,false);
				}
				
				image_index = 1;
				scale_x_to	= hover_scale;
				scale_y_to	= hover_scale;
			}
			else {
				sfx_once = false;
				
				image_index = 0;
				scale_x_to	= 1;
				scale_y_to	= 1;
			}			
			break;
		}
		case 1: { //Options
			
			x = lerp(x,x_to-options_x_offset,	options_move_spd);
			y = lerp(y,y_to,					options_move_spd);
			if(object_index == obj_main_menu_button_options) {
				image_xscale	= lerp(image_xscale,scale_x_to,scale_spd);
				image_yscale	= lerp(image_yscale,scale_y_to,scale_spd);					
				if(place_meeting(x,y,obj_cursor)) {
					scale_x_to	= hover_scale;
					scale_y_to	= hover_scale;
					depth		= depth_front;
				}
				else {
					scale_x_to	= 1;
					scale_y_to	= 1;
					depth		= orig_depth;
				}			
			}
			else {
				image_xscale = lerp(image_xscale,1,scale_spd);
				image_yscale = lerp(image_yscale,1,scale_spd);
			}
			break;
		}
		case 2: { //Start
			image_index		= 0;
			x				= lerp(x,x_to,move_spd);
			y				= lerp(y,y_to,move_spd);
			image_xscale	= lerp(image_xscale,1,scale_spd);
			image_yscale	= lerp(image_yscale,1,scale_spd);			
			break;	
		}
		default: break;
	}
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,c_white,image_alpha);
}