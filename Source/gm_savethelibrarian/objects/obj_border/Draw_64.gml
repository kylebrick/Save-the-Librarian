///@desc Self

draw_self();

if	(room == rm_000_startup)		||
	(room == rm_002_intro_cutscene) ||
	(room == rm_003_char_select)	image_index = 0;
else								image_index = 1;