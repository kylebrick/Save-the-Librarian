///@desc Sine

//Reset Sine
if(!sine_set) {sine_set = true;
	sine_spd	= random_range(sine_spd_min	,sine_spd_max	);
	sine_amp	= random_range(sine_amp_min, sine_amp_max	);
	sine_freq	= random_range(sine_freq_min,sine_freq_max	);
	switch(image_index) {
		case 0:  {depth = depth-1;	break;}
		case 1:  {depth = depth-2;	break;}
		case 2:  {depth = depth-3;	break;}
		case 3:  {depth = depth-4;	break;}
		case 4:  {depth = depth-5;	break;}
		case 5:  {depth = depth-1;	break;}
		case 6:  {depth = depth-2;	break;}
		case 7:  {depth = depth-3;	break;}
		case 8:  {depth = depth-4;	break;}
		case 9:  {depth = depth-5;	break;}
		default: {					break;}
	}
}

y			= scr_sine_wave(sine_time,sine_freq,sine_amp,sine_mid);
sine_time	+= sine_spd;