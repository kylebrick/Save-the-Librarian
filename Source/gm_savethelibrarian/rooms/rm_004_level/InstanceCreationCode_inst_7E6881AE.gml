function _trigger() {
	scr_screen_shake(2,2);
	audio_play_sound(sfx_barrier_open,0,false);
	instance_destroy(inst_250D990A);
	instance_destroy(inst_1F310430);
	instance_destroy(inst_365DA9C5);
	instance_destroy(inst_3707A23E);
	instance_destroy(inst_6E11BC1F);
	instance_destroy(inst_12EED702);
	instance_destroy(inst_10520313);
	instance_destroy(inst_75885078);
	instance_destroy(inst_47E8D35E);
	instance_destroy(inst_3D85495);
	instance_destroy(inst_12D69774);
}