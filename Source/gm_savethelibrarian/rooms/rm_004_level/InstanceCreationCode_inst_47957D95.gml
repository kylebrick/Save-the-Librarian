function _trigger() {
	var _lyle		= global.director.char_get_name("lyle_brary")	;
	var _archie		= global.director.char_get_name("archie_ives")	;
	scr_create_textbox(_lyle,_archie,
		[
			[_archie,"Did you remember to bring your lunchbox, Lyle?"],
			[_lyle,"I think I may have dropped it into the void."],
			[_archie,"...oh. Uh...huh..."],
			[_lyle,"Will you be my lunchbox, Archie?"],
			[_archie,"Not a chance. Now, solve this puzzle!"]
		],
		function() {room_goto(rm_005_puzzle);}
	);
}