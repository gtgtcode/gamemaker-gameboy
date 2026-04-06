//Draws Header
draw_set_font(Font_GUI);
draw_set_color(c_white);

if (global.roms_folder_exists) {
    // Checks for ROMs Folder
    draw_set_color(c_green);
    draw_text(30, 30, global.cpu_started ? "CPU started successfully." : "CPU Initialization Failed.");

    // Lists files if existing
    if (array_length(global.files) == 0) {
        draw_set_color(c_yellow);
        draw_text(30, 90, "ROMs Folder Empty. Add ROMs to Play.");    
    } else {
        for (var i = 0; i < array_length(global.files); i += 1) {
            var file_name = global.files[i];

            // Truncate to 30 chars and add "..." if needed
            if (string_length(file_name) > 42) {
                file_name = string_copy(file_name, 1, 42) + "...";
            }

            if (global.game_selected == i) {
                draw_set_color(c_yellow);
            } else {
                draw_set_color(c_white);
            }

            draw_text(30, 90 + (i * 30), file_name);
        }
    }
}
//Draws Reload Message
draw_set_color(c_white);
draw_text(30,516,"Press 'R' to Reload. 'O' for Options. gtGB - v0.1")