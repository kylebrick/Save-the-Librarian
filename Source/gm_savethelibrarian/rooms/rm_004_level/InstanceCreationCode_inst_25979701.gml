function _trigger() {
	var _lyle		= global.director.char_get_name("lyle_brary")	;
	var _ms_info	= global.director.char_get_name("miss_info" )	;
	scr_create_textbox(_lyle,_ms_info,
		[
			[_ms_info,"Hee hee. So, I guess the textbox is working after all, eh?"],
			[_lyle,"This madness has to end, Miss Information!"],
			[_ms_info,"I agree. Let's see what you're made of, kid."],
		],
		function() {room_goto(rm_005_puzzle);}
	);
}