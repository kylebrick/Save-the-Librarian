function scr_dialogue_paige_miss_info_01(){
	var _pl			= global.director.char_get_name("paige_turner")	;
	var _ms_info	= global.director.char_get_name("miss_info" )	;
	scr_create_textbox(_pl,_ms_info,
		[
			[_ms_info,	"Hee hee. So, I guess the textbox is working after all, eh?"],
			[_pl,		"This madness has to end, Miss Information!"],
			[_ms_info,	"I agree. Let's see what you're made of, kid."],
		],
		function() {room_goto(rm_005a_puzzle_brooke);}
	);		
}