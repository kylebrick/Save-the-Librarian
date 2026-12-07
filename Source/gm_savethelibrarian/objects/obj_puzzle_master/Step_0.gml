///@desc Track Outcomes

switch(puzzle) {
	case 0: break; //Init
	case 1: { //Thesis Statement
		
		break;
	}
	case 2: { //Sort Keywords
		
		break;
	}
	case 3: { //Peer Review
		
		break;
	}
	case 4: { //Paper Structure
		
		break;
	}
	case 5: { //Parse Quotes
		
		break;
	}
	case 6: { //Methodology
		
		break;
	}
	case 7: { //Citing Sources
		
		break;
	}
	case 8: { //Physical Journal
		
		break;
	}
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