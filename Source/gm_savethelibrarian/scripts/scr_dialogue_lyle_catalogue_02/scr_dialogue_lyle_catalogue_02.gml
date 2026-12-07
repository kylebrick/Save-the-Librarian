function scr_dialogue_lyle_catalogue_02(){
	var _pl			= global.director.char_get_name("lyle_brary")	;
	var _cat		= global.director.char_get_name("cat_a_logue")	;
	scr_create_textbox(_pl,_cat,
		[
			[_pl,	"I'm so tired."],
			[_cat,	"Me too. Keep going though you're almost there."],
		],
		function() {
			with(inst_7F045B91) _trigger();
		}
	);	
}