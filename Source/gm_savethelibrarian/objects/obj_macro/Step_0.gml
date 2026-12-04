///@desc Debug

var _lay_id		= layer_get_id		("Macro");
var _lay_vis	= layer_get_visible	(_lay_id);
layer_set_visible(_lay_id,global.debug_commands);