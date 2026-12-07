function scr_dialogue_paige_brooke_02(){
	var _pl			= global.director.char_get_name("paige_turner")		;
	var _brooke		= global.director.char_get_name("brooke_stacks")	;
	scr_create_textbox(_pl,_brooke,
		[
			[_pl,		"*snail noises*"],
			[_brooke,	"Hey! That's *my* line!"]
		],
		function() {
			with(inst_53F98010) _trigger();
		}
	);
}