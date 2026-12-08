function _trigger() {
	scr_screen_shake(2,2);
	audio_play_sound(sfx_barrier_open,0,false);
	
	instance_destroy(inst_207DB207);
	instance_destroy(inst_6FE6250);
	instance_destroy(inst_284FF2AB);
	instance_destroy(inst_4CCF1015);
	instance_destroy(inst_56456543);
	instance_destroy(inst_9229A0B);
	
	obj_director.archie_ives	= true;
	global.pl_control_ui		= true;
}