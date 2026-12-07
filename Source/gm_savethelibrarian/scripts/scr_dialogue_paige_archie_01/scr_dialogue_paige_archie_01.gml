function scr_dialogue_paige_archie_01(){
	var _pl			= global.director.char_get_name("paige_turner")	;
	var _archie		= global.director.char_get_name("archie_ives")	;
	scr_create_textbox(_pl,_archie,
		[
			[_archie,	"Did you remember to bring your lunchbox, Lyle?"],
			[_pl,		"I think I may have dropped it into the void."],
			[_archie,	"...oh. Uh...huh..."],
			[_pl,		"Will you be my lunchbox, Archie?"],
			[_archie,	"Not a chance. But I can open the way! Good luck!"]
		],
		function() {
			with(inst_7F83F876) _trigger();
		}
	);
}