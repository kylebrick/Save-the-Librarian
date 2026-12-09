///@desc Track Outcomes

switch(room) {
	case rm_005a_puzzle_thesis: { //Thesis Statement
		
		if	(instance_exists(obj_thesis_answer_01)) &&
			(instance_exists(obj_thesis_answer_02)) &&
			(instance_exists(obj_thesis_answer_03)) &&
			(instance_exists(obj_thesis_answer_04)) &&
			(instance_exists(obj_thesis_answer_05)) {
				if	( obj_thesis_answer_01.selected) &&
					(!obj_thesis_answer_02.selected) &&
					(!obj_thesis_answer_03.selected) &&
					( obj_thesis_answer_04.selected) &&
					( obj_thesis_answer_05.selected) room_goto_next();
			}
		break;
	}
	case rm_005b_puzzle_keywords: { //Sort Keywords
		
		break;
	}
	default: break;
}

//Puzzle Increment
if(keyboard_check_pressed(vk_space)) {
	//if(puzzle < (array_length(puzzle_names)-1)) puzzle++;
	switch(room) {
		case rm_005a_puzzle_brooke: {
			global.pl_control_ui = true;
			with(obj_director) {
				pl_ov_pos_spawn_x	= 312;
				pl_ov_pos_spawn_y	= 168;
				brooke_puzzle		= true;
			}
			room_goto(rm_004_level);
			break;
		}
		case rm_005b_puzzle_catalogue: {
			global.pl_control_ui = true;
			with(obj_director) {
				pl_ov_pos_spawn_x	= 456;
				pl_ov_pos_spawn_y	= 184;
				catalogue_puzzle	= true;
			}
			room_goto(rm_004_level);
			break;	
		}
		case rm_005c_puzzle_ruler: {
			break;	
		}
		case rm_005d_puzzle_miss_info: {
			break;	
		}
	}
}