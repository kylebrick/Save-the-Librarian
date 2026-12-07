function scr_dialogue_paige_brooke_01(){
	var _pl			= global.director.char_get_name("paige_turner")		;
	var _brooke		= global.director.char_get_name("brooke_stacks")	;
	scr_create_textbox(_pl,_brooke,
		[
			[_pl,		"Do you think you could let me pass?"],
			[_brooke,	"*snail noises*"],
			[_pl,		"That won't deter me! I see through your tricks."],
			[_brooke,	"*annoyed snail noises*"],
			[_pl,		"...wait, what kind of noises do snails make anyway?"],
			[_brooke,	"*pulls puzzle from the abyss to be solved*"]
		],
		function() {
			audio_stop_all(); global.pl_control_ui = true;
			room_goto(rm_005a_puzzle_brooke);
		}
	);		
}