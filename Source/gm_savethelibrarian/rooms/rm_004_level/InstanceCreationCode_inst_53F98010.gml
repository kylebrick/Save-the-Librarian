function _trigger() {
	scr_screen_shake(2,2);
	audio_play_sound(sfx_barrier_open,0,false);
	instance_destroy(inst_525AE4FB);
	instance_destroy(inst_66CFB39);
	instance_destroy(inst_78B59316);
	instance_destroy(inst_7E6109A0);
	instance_destroy(inst_1F1A9838);
	instance_destroy(inst_5FF36960);
	
	obj_director.brooke_puzzle = true;
	global.pl_control_ui = true;
}