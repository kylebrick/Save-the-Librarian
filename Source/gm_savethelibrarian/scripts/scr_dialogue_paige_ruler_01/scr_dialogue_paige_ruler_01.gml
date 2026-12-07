function scr_dialogue_paige_ruler_01(){
	var _pl			= global.director.char_get_name("paige_turner")	;
	var _ruler		= global.director.char_get_name("the_ruler")	;
	scr_create_textbox(_pl,_ruler,
		[
			[_ruler,"You DARE threaten my RULE?!"],
			[_pl,	"I'm- what?"],
			[_ruler,"Insolent insubordinate troglodyte. I will make an example of thee!"],
			[_pl,	"...with a puzzle?"],
			[_ruler,"OF COURSE! IT IS THE BEST MEANS OF DOMINATING YOUR ENEMIES!"],
			[_pl,	"You know, as a ruler, I figured you'd be a bit more measured."],
			[_ruler,"Silence, fool! And kneel before my puzzle mastery."]
		],
		function() {room_goto(rm_005a_puzzle_brooke);}
	);	
}