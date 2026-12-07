function scr_dialogue_paige_catalogue_01(){
	var _pl			= global.director.char_get_name("paige_turner")	;
	var _cat		= global.director.char_get_name("cat_a_logue")	;
	scr_create_textbox(_pl,_cat,
		[
			[_pl,	"Ok. I'm ready to solve your puzzle."],
			[_cat,	"Hum dee dum dum... dee day..."],
			[_pl,	"H-...hello?"],
			[_cat,	"I'll be with you in a moment. Thank you."],
			[_pl,	"Don't you have a puzzle for me to solve?"],
			[_cat,	"Oh yes, I do. But first..."],
			[_cat,	"...this goes over here... and this goes- yes. Yes indeed."],
			[_pl,	"I take it sorting is an intimate process for you?"],
			[_cat,	"Mhm. Quite."],
			[_pl,	"Can I solve the puzzle please?"],
			[_cat,	"So impatient. Alright. A brain-tingler' for you then."],
		],
		function() {
			audio_stop_all(); global.pl_control_ui = true;
			room_goto(rm_005b_puzzle_catalogue);
		}
	);	
}