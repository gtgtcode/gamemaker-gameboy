//Draws Header
draw_set_font(Font_GUI);
draw_set_color(c_white);
draw_text(30,30,"Gameboy Emu - by George Thomas");

if (global.roms_folder_exists) {
	//Checks for ROMs Folder
	draw_set_color(c_green);
	draw_text(30,60, global.cpu_started ? "CPU started successfully." : "CPU Initialization Failed.");
	//Lists files if existing.
	if (global.files == []) {
		draw_set_color(c_red);
		draw_text(30,120,"No ROMs Found.");	
	} else {
		 }
		for (var i = 0; i < array_length(global.files); i += 1) {
			if (global.game_selected == i) {
					draw_set_color(c_orange);
					draw_text(30,120+(i * 30),global.files[i]); 
				}
				else 
				{
					draw_set_color(c_white)
					draw_text(30,120+(i * 30),global.files[i]); 
			}
		
	}
}

//Draws Reload Message
draw_set_color(c_white);
draw_text(30,516,"Press 'R' to Reload.")