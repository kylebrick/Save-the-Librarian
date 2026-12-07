function scr_dialogue_lyle_brooke_01(){
	var _pl			= global.director.char_get_name("lyle_brary")		;
	var _brooke		= global.director.char_get_name("brooke_stacks")	;
	scr_create_textbox(_lyle,_pl,
		[
			[_lyle,"Do you think you could let me pass?"],
			[_pl,"*snail noises*"],
			[_lyle,"That won't deter me! I see through your tricks."],
			[_pl,"*annoyed snail noises*"],
			[_lyle,"...wait, what kind of noises do snails make anyway?"],
			[_pl,"*pulls puzzle from the abyss to be solved*"]
		],
		function() {room_goto(rm_005_puzzle);}
	);	
}