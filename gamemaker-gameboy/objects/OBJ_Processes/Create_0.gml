//For GUI navigation. Selected option.
selection_timer = 0;
global.game_selected = 0;

//CPU Initialization Check. Returns false by default.
global.cpu = 0;
global.cpu_started = false;
SCR_InitCPU();

//Sets window size.
window_set_size(640,576);

//Checks for ROMs folder, creates if nonexistent. Sets global variable.
global.roms_folder_exists = false;
if (!directory_exists(working_directory + "ROMs")) {
	directory_create(working_directory + "ROMs");
}

if (directory_exists(working_directory + "ROMs")) {
	global.roms_folder_exists = true;
}

//Fetches ROM files and returns as global array.
global.files = [];
var _file_name = file_find_first(working_directory + "ROMs/*.gb", 0);

while (_file_name != "")
{
    array_push(global.files, _file_name);

    _file_name = file_find_next();
}


