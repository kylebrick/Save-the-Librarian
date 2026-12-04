///@desc Sine

//Reset Sine
if(!sine_set) {sine_set = true;
	sine_spd	= random_range(sine_spd_min	,sine_spd_max	);
	sine_amp	= random_range(sine_amp_min, sine_amp_max	);
	sine_freq	= random_range(sine_freq_min,sine_freq_max	);
}

x			= scr_sine_wave(sine_time,sine_freq,sine_amp,sine_mid);
sine_time	+= sine_spd;