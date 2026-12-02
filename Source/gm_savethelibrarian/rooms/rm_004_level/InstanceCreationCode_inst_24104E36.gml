function _trigger() {
	var _lyle		= global.director.char_get_name("lyle_brary")	;
	var _ruler		= global.director.char_get_name("the_ruler")	;
	scr_create_textbox(_lyle,_ruler,
		[
			[_ruler,"You DARE threaten my RULE?!"],
			[_lyle,"I'm- what?"],
			[_ruler,"Insolent insubordinate troglodyte. I will make an example of thee!"],
			[_lyle,"...with a puzzle?"],
			[_ruler,"OF COURSE! IT IS THE BEST MEANS OF DOMINATING YOUR ENEMIES!"],
			[_lyle,"You know, as a ruler, I figured you'd be a bit more measured."],
			[_ruler,"Silence, fool! And kneel before my puzzle mastery."]
		],
		function() {room_goto(rm_005_puzzle);}
	);
}