/// @description Insert description here
// You can write your code in this editor

selection_timer = selection_timer - 1;
var _selection_timer_max = 15;
var _selection_timer_min = 0;

if (keyboard_check(ord("R"))) {
	game_restart();
}

if (keyboard_check(vk_up)) {
	if global.game_selected > _selection_timer_min and selection_timer < _selection_timer_min {
		selection_timer = _selection_timer_max;
		global.game_selected--;
	}
}

if (keyboard_check(vk_down)) {
	if global.game_selected < (array_length(global.files) - 1) and selection_timer < _selection_timer_min {
		selection_timer = _selection_timer_max;
		global.game_selected++;
	}
}
