///@desc Init

speed			= random_range(1,2);

state			= 0;
alpha			= 0;
alpha_spd		= 0.05;
alpha_del		= 0.75;

image_speed		= 0;
image_index		= irandom_range(0,image_number-1);
image_xscale	= choose(0.25,0.5,0.75);
image_yscale	= choose(0.25,0.5,0.75);