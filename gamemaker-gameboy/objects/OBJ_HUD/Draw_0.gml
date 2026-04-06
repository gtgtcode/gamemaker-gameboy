draw_set_font(Font_GUI);
draw_set_color(c_white);
draw_text(30,30,"Gameboy Emu - by George Thomas");

var _files = [];
var _file_name = file_find_first(working_directory + "ROMs/*.gb", 0);

while (_file_name != "")
{
    array_push(_files, _file_name);

    _file_name = file_find_next();
}

file_find_close();

if (directory_exists(working_directory + "ROMs/")) {
	draw_set_color(c_green);
	draw_text(30,60,"ROMs Folder Loaded.");
	if (_files == []) {
		draw_set_color(c_red);
		draw_text(30,120,"No ROMs Found.");	
	} else {
		draw_set_color(c_white);
		for (var i = 0; i < array_length(_files); i += 1) {draw_text(30,120+(i * 30),_files[i]); }
		
	}
}

draw_set_color(c_white);
draw_text(30,516,"Press 'R' to Reload.")