///@desc scr_set_global_font()
function scr_set_global_font(){
	switch(global.font_dithering) {
		case true:  {draw_set_font(global.font_default_dith	);	break;}
		case false: {draw_set_font(global.font_default		);	break;}
		default:	{											break;}
	}
}