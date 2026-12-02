function _trigger() {
	var _lyle		= global.director.char_get_name("lyle_brary")		;
	var _brooke		= global.director.char_get_name("brooke_stacks")	;
	scr_create_textbox(_lyle,_brooke,
		[
			[_lyle,"Do you think you could let me pass?"],
			[_brooke,"*snail noises*"],
			[_lyle,"That won't deter me! I see through your tricks."],
			[_brooke,"*annoyed snail noises*"],
			[_lyle,"...wait, what kind of noises do snails make anyway?"],
			[_brooke,"*pulls puzzle from the abyss to be solved*"]
		],
		function() {room_goto(rm_005_puzzle);}
	);
}