function _trigger() {
	scr_screen_shake(2,2);
	audio_play_sound(sfx_barrier_open,0,false);
	instance_destroy(inst_463EAE65);
	instance_destroy(inst_2A5C6A30);
	instance_destroy(inst_6C9F7397);
	instance_destroy(inst_19F99E2F);
	instance_destroy(inst_60886BEB);
	instance_destroy(inst_19D989AC);
	
	global.pl_control_ui = true;
}