///@desc States

switch(state) {
	case 0: {
		x_to = xstart;
		y_to = ystart;
		y = lerp(y,y_to,move_spd);
		break;
	}
	case 1: {
		x_to = xstart;
		y_to = y_offset;
		y = lerp(y,y_to,move_spd);
		
		if(abs(y-y_to) < 0.1) state++;
		break;	
	}
	case 2:		{
		if(descr_alpha < 1) {descr_alpha += descr_alpha_spd;}

		image_xscale	= lerp(image_xscale,scale_x_to,scale_spd);
		image_yscale	= lerp(image_yscale,scale_y_to,scale_spd);
		
		if(!selected) {
			y = y_offset;
			if(place_meeting(x,y,obj_cursor)) {
				if(!sfx_once) {sfx_once = true;
					audio_play_sound(sfx_button_hover,0,false);
				}
				scale_x_to	= hover_scale;
				scale_y_to	= hover_scale;
			}
			else {
				sfx_once = false;

				scale_x_to	= 1;
				scale_y_to	= 1;
			}
		}
		else {
			scale_x_to	= hover_scale;
			scale_y_to	= hover_scale;
			y = y_offset-2;
		}
		break;	
	}
	default:	{							break;}
}