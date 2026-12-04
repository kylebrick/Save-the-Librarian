/// @desc Init

global.vol_master	= 0.7;
global.vol_music	= 0.5;
global.vol_sfx		= 0.6;

aud_group_music		= audiogroup_music; audio_group_load(aud_group_music);
aud_group_sfx		= audiogroup_sfx;	audio_group_load(aud_group_sfx);
aud_gain_spd		= 144;