/// @description Insert description here
// You can write your code in this editor

if (keyboard_check(ord("R"))) {
	game_restart();
}

if (keyboard_check(vk_up)) {
	if global.game_selected > 0 { global.game_selected-- }
}

if (keyboard_check(vk_down)) {
	if global.game_selected < array_length(global.files) - 1 { global.game_selected++ }
}
