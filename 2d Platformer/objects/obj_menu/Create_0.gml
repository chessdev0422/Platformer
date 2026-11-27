depth = -100;

scr_controls_setup();
scr_get_controls();

//create all the menu enums

	enum menu_pages
	{
		main,
		settings,
		audio,
		graphics,
		controls,
		difficulty
	}

	enum menu_options_main
	{
		cont,
		settings,
		quit
	}

	enum menu_options_settings
	{
		audio,
		graphics,
		controls,
		back,
	}

	enum menu_options_audio
	{
		master,
		sfx,
		music,
		back,
	}

	enum menu_options_graphics
	{
		screenshake,
		brightness,
		low_health,
		back,
	}
	
	enum menu_options_controls
	{
		key_right,
	    key_left,
	    key_down,
	    key_jump,
		key_up,
	    key_run,
		key_dash,
	    key_attack,
		key_accept_interact,
		key_map,
		key_inv,
		key_menu,
		key_buy_multiple,
		back,
	}
	
//--------------/

//create the enum for function execute type

enum menu_option_type
{
	page_transfer, //changing pages
	action, //performing an action (continuing, quitting game, etc)
	slider, //changing settings via a slider (audio, brightness)
	button, //a button that shifts between boolean vals (true or false essentially)
	input, //changing controls, selecting a player input 
	shift //shifting between options (colorblind mode)
}

//----------

current_menu_page = menu_pages.main;
current_menu_option = -1;

//create the function to match the strings and then execute the correct function to perform in game actions
global.menu_functions = {

    none: function(_target) {
        //do nothing
    },

    continue_game: function(_target) {
		//for right now. . .
		other.menuShowing = false;
		global.paused = false;
	},

	go_to_page: function(_target) {
		other.current_menu_page = _target;
		//show_debug_message(current_menu_page);
	},

	quit_game: function(_target) {
		//for right now. . .
		game_end();
	},

	shift_val: function(_val) {
		other.menu_option[other.current_menu_page][other.current_menu_option][4] = _val;


		switch (other.current_menu_option)
	    {
	        case menu_options_graphics.screenshake:
	            global.screenshakeVal = _val;
	            scr_save_value("screenshake", _val, true);
	        break;
	    }
	},

	change_bool: function(_bool) {
		var _new_value = !other.menu_option[other.current_menu_page][other.current_menu_option][4];

	    other.menu_option[other.current_menu_page][other.current_menu_option][4] = _new_value;

	    switch (other.current_menu_option)
	    {
	        case menu_options_graphics.low_health:
	            global.lowHealthVFX = _new_value;
	            scr_save_value("lowhealth", _new_value, true);
	        break;
	    }
	},

	slider: function(_val) {
		var _option = other.menu_option[other.current_menu_page][other.current_menu_option];

		_option[4] = _val;
		_option[3] = _val;

		switch (other.current_menu_page)
	    {
	        case menu_pages.audio:
	            switch (other.current_menu_option)
	            {
	                case menu_options_audio.master:
	                    global.masterVol = _val;
	                    scr_save_value("master", _val, true);
	                break;

	                case menu_options_audio.sfx:
	                    global.SFXVol = _val;
	                    scr_save_value("sfx", _val, true);
	                break;

	                case menu_options_audio.music:
	                    global.musicVol = _val;
	                    scr_save_value("music", _val, true);
	                break;
	            }
	        break;

	        case menu_pages.graphics:
	            switch (other.current_menu_option)
	            {
	                case menu_options_graphics.brightness:
	                    global.brightness = _val;
	                    scr_save_value("brightness", _val, true);
	                break;
	            }
	        break;
	    }
	},
	
	change_key: function(_key) {
		other.menu_option[other.current_menu_page][other.current_menu_option][4] = _key;
		switch (other.current_menu_option)
	    {
	        case menu_options_controls.key_right:
	            global.key_right = _key;
	        break;

	        case menu_options_controls.key_left:
	            global.key_left = _key;
	        break;

	        case menu_options_controls.key_down:
	            global.key_down = _key;
	        break;

	        case menu_options_controls.key_jump:
	            global.key_jump = _key;
	        break;

	        case menu_options_controls.key_up:
	            global.key_up = _key;
	        break;

	        case menu_options_controls.key_run:
	            global.key_run = _key;
	        break;

	        case menu_options_controls.key_dash:
	            global.key_dash = _key;
	        break;

	        case menu_options_controls.key_attack:
	            global.key_attack = _key;
	        break;

	        case menu_options_controls.key_accept_interact:
	            global.key_accept_interact = _key;
	        break;

	        case menu_options_controls.key_map:
	            global.key_map = _key;
	        break;

	        case menu_options_controls.key_inv:
	            global.key_inv = _key;
	        break;

	        case menu_options_controls.key_menu:
	            global.key_menu = _key;
	        break;

	        case menu_options_controls.key_buy_multiple:
	            global.key_buy_multiple = _key;
	        break;
	    }

	    save_controls();
	}
}

//using items
function apply_menu_function(_menu_array_string, _target = -1) 
{
    var _key = _menu_array_string;
    global.menu_functions[$ _key](_target);
}
//-----------


//create all the options arrays
//[name, option type (listed above), function to execute, target page or stored value (optional), value to change (optional, if entered, then stored the maximum number in the range for the previous arg) ]

//main page---------------/

//continue
menu_option[menu_pages.main][menu_options_main.cont] = ["Continue", menu_option_type.action, "continue_game"];
//settings
menu_option[menu_pages.main][menu_options_main.settings] = ["Settings", menu_option_type.page_transfer, "go_to_page", menu_pages.settings];
//quit
menu_option[menu_pages.main][menu_options_main.quit] = ["Quit", menu_option_type.action, "quit_game"];

//settings page------------/

//audio
menu_option[menu_pages.settings][menu_options_settings.audio] = ["Audio", menu_option_type.page_transfer, "go_to_page", menu_pages.audio];
//graphics
menu_option[menu_pages.settings][menu_options_settings.graphics] = ["Graphics", menu_option_type.page_transfer, "go_to_page", menu_pages.graphics];
//controls
menu_option[menu_pages.settings][menu_options_settings.controls] = ["Controls", menu_option_type.page_transfer, "go_to_page", menu_pages.controls];

//back
menu_option[menu_pages.settings][menu_options_settings.back] = ["Back", menu_option_type.page_transfer, "go_to_page", menu_pages.main];

//audio page--------------/
//(volume ranging 0 to 1 for the final input)

//master volume
menu_option[menu_pages.audio][menu_options_audio.master] = ["Master", menu_option_type.slider, "slider", 1, scr_save_value("master", global.masterVol)];
menu_option[menu_pages.audio][menu_options_audio.master][3] = menu_option[menu_pages.audio][menu_options_audio.master][4];
//set 3 = 4
//sfx volume
menu_option[menu_pages.audio][menu_options_audio.sfx] = ["SFX", menu_option_type.slider, "slider", 1, scr_save_value("sfx", global.SFXVol)];
menu_option[menu_pages.audio][menu_options_audio.sfx][3] = menu_option[menu_pages.audio][menu_options_audio.sfx][4];
//music volume
menu_option[menu_pages.audio][menu_options_audio.music] = ["Music", menu_option_type.slider, "slider", 1, scr_save_value("music", global.musicVol)];
menu_option[menu_pages.audio][menu_options_audio.music][3] = menu_option[menu_pages.audio][menu_options_audio.music][4];

//back
menu_option[menu_pages.audio][menu_options_audio.back] = ["Back", menu_option_type.page_transfer, "go_to_page", menu_pages.settings];

//graphics page-----------/

//screenshake (shift val takes an input array and shifts between them. Displays the current selected "shift" and changes the value to the second index in the supplied array)
menu_option[menu_pages.graphics][menu_options_graphics.screenshake] = ["Screenshake", menu_option_type.shift, "shift_val", [["None", 0], ["Low", 0.5], ["Normal", 1]],  scr_save_value("screenshake", global.screenshakeVal)];
//brightness
menu_option[menu_pages.graphics][menu_options_graphics.brightness] = ["Brightness", menu_option_type.slider, "slider", 1, scr_save_value("brightness", global.brightness)];
menu_option[menu_pages.graphics][menu_options_graphics.brightness][3] = menu_option[menu_pages.graphics][menu_options_graphics.brightness][4];
//low health vfx (flashing screen, etc)
menu_option[menu_pages.graphics][menu_options_graphics.low_health] = ["Low Health Effects", menu_option_type.button, "change_bool", 1, scr_save_value("lowhealth", global.lowHealthVFX)]; //1 for true

//back
menu_option[menu_pages.graphics][menu_options_graphics.back] = ["Back", menu_option_type.page_transfer, "go_to_page", menu_pages.settings];


//controls pages-----------/
menu_option[menu_pages.controls][menu_options_controls.key_right] = ["Right", menu_option_type.input, "change_key", scr_keytostring(global.key_right), global.key_right];
menu_option[menu_pages.controls][menu_options_controls.key_left] = ["Left", menu_option_type.input, "change_key", scr_keytostring(global.key_left), global.key_left];
menu_option[menu_pages.controls][menu_options_controls.key_down] = ["Crouch/Down", menu_option_type.input, "change_key", scr_keytostring(global.key_down), global.key_down];
menu_option[menu_pages.controls][menu_options_controls.key_up] = ["Look Up", menu_option_type.input, "change_key", scr_keytostring(global.key_up), global.key_up];
menu_option[menu_pages.controls][menu_options_controls.key_jump] = ["Jump", menu_option_type.input, "change_key", scr_keytostring(global.key_jump), global.key_jump];
menu_option[menu_pages.controls][menu_options_controls.key_run] = ["Run", menu_option_type.input, "change_key", scr_keytostring(global.key_run), global.key_run];
menu_option[menu_pages.controls][menu_options_controls.key_dash] = ["Dash", menu_option_type.input, "change_key", scr_keytostring(global.key_dash), global.key_dash];
menu_option[menu_pages.controls][menu_options_controls.key_attack] = ["Attack", menu_option_type.input, "change_key", scr_keytostring(global.key_attack), global.key_attack];
menu_option[menu_pages.controls][menu_options_controls.key_accept_interact] = ["Accept/Interact", menu_option_type.input, "change_key", scr_keytostring(global.key_accept_interact), global.key_accept_interact];
menu_option[menu_pages.controls][menu_options_controls.key_map] = ["Map", menu_option_type.input, "change_key", scr_keytostring(global.key_map), global.key_map];
menu_option[menu_pages.controls][menu_options_controls.key_inv] = ["Inventory", menu_option_type.input, "change_key", scr_keytostring(global.key_inv), global.key_inv];
menu_option[menu_pages.controls][menu_options_controls.key_buy_multiple] = ["Bulk Purchase", menu_option_type.input, "change_key", scr_keytostring(global.key_buy_multiple), global.key_buy_multiple];
menu_option[menu_pages.controls][menu_options_controls.key_menu] = ["Menu", menu_option_type.input, "change_key", scr_keytostring(global.key_menu), global.key_menu];
menu_option[menu_pages.controls][menu_options_controls.back] = ["Back", menu_option_type.page_transfer, "go_to_page", menu_pages.settings];

//set up menu vars
menuShowing = false;

//get separation values
sep = 20; //the vertical separation between menu elements
line_buffer = 10; //the amount of pixels the text is from the line



//option type variables
slider_line_width = 64;

//menu interaction

//control input selection
menu_waiting_for_key = false;

//slider
menu_slider_dragging = false;
menu_slider_hover = false;

//shift
left_arrow_hover = false;
right_arrow_hover = false;


//keyboard navigation
menu_key_delay = 0;
menu_key_speed = 8;

//menu background
backgroundSpr = spr_inv_background;