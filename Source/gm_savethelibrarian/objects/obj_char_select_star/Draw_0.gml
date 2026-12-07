///@desc Appear & Destroy

if		(state == 0) {
	if(alpha < 1) alpha += alpha_spd;
	else if(alpha >= 1) {alpha = 1;
		if(!alarm[0]) alarm[0] = global.game_spd*alpha_del;
	}
}
else if	(state == 1) {
	if(alpha > 0) alpha -= alpha_spd;
	else if(alpha <= 0) instance_destroy();
}
image_alpha = alpha;
draw_self();