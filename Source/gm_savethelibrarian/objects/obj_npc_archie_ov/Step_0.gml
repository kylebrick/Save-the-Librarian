///@desc Destroy

if(obj_director.archie_ives) {
	if(!interact_once) {interact_once = true;
		instance_destroy(instance_nearest(x,y,obj_tile_interact));
	}
}