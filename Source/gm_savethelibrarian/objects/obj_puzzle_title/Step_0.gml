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
		break;	
	}
	default:	{							break;}
}