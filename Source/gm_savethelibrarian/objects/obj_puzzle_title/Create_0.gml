///@desc Init

x_to			= xstart;
y_to			= ystart;
y_offset		= ystart+32;
move_spd		= 0.1;

state			= 0;
init_delay		= 1;

draw_set_font(global.font_main_dith);
switch(room) {
	case rm_005a_puzzle_thesis: {
		descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";	
		break;
	}
	case rm_005b_puzzle_keywords: {
		descr			= "* Now we must craft keywords to use when we search through the journal website to help us find articles to back up our argument/thesis statement? [Click and drag keywords to move them around].";	
		break;
	}
	case rm_005c_puzzle_articles: {
		descr			= "* There are two documents that look promising to support your argument. However, one is peer-reviewed and one is not. Peer-review ensures that other researchers and scholars have read and conducted a fact-finding process. [Select the better option].";	
		break;
	}
	case rm_005d_puzzle_structure: {
		descr			= "* It is important to craft the structure of your paper to determine what your research process will look like. Place the items in the order of the typical research structure [Click and drag to sort].";	
		break;
	}
	default: break;
	/*
	case rm_005e_puzzle_quote: {
		descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";	
		break;
	}
	case rm_005f_puzzle_method: {
		descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";	
		break;
	}
	case rm_005g_puzzle_sources: {
		descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";	
		break;
	}
	case rm_005h_puzzle_journal: {
		descr			= "* A thesis statement is the core problem or idea you will be exploring in your paper that forms the basis of the body of your research. Which of these do we want to include for our thesis on how to Save the Librarian? [Select all that apply].";	
		break;
	}
	*/
}
descr_x			= -96;
descr_y			= 14;
descr_sep		= 9;
descr_wid		= 264;
descr_padding	= 4;
descr_col		= c_white;
descr_scale		= 0.75;
descr_alpha		= 0;
descr_alpha_spd = 0.05;
descr_box_w		= descr_wid*descr_scale;
descr_box_h		= string_height_ext(descr,descr_sep,descr_wid)*descr_scale;

image_speed = 0;

alarm[0] = global.game_spd*init_delay;