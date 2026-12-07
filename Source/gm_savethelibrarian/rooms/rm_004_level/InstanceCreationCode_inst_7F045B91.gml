function _trigger() {
	scr_screen_shake(2,2);
	audio_play_sound(sfx_barrier_open,0,false);
	instance_destroy(inst_20294AAA);
	instance_destroy(inst_47037DF7);
	instance_destroy(inst_3DEDA16F);
	instance_destroy(inst_462B198A);
	instance_destroy(inst_18FD7A0);
	instance_destroy(inst_2DC7F165);
	
	global.pl_control_ui = true;
}