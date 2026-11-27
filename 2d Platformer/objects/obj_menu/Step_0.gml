scr_get_controls();

if menuKey && (!global.paused || (global.paused && menuShowing))
{
	menuShowing = !menuShowing;
	global.paused = !global.paused;
	current_menu_page = menu_pages.main;
}


if menuShowing
{
    var _cam_x = camera_get_view_x(view_camera[0]);
    var _cam_y = camera_get_view_y(view_camera[0]);
    var _cam_w = camera_get_view_width(view_camera[0]);
    var _cam_h = camera_get_view_height(view_camera[0]);

    var _menu = menu_option[current_menu_page];
    var _menu_length = array_length(_menu);

    var _start_x = _cam_x + _cam_w / 2;

    //calculate menu height
    var _line_height = 0;

    for (var i = 0; i < _menu_length; i++)
    {
        var _row_height = string_height(_menu[i][0]);
        _line_height = (sep + _row_height) * i;
    }

    if current_menu_page == menu_pages.controls
    {
        _line_height /= 2;
    }

    var _start_y = _cam_y + _cam_h / 2 - _line_height / 2;

    //maximum widths for controls layout
    var _left_max_width = 0;
    var _right_max_width = 0;

    for (var i = 0; i < _menu_length; i++)
    {
        var _text_width = string_width(_menu[i][0]);

        if i <= _menu_length / 2 - 1
        {
            _left_max_width = max(_left_max_width, _text_width);
        }
        else
        {
            _right_max_width = max(_right_max_width, _text_width);
        }
    }

    //find mouse selection
    var _mouse_option = -1;

    for (var i = 0; i < _menu_length; i++)
    {
        var _row_height = string_height(_menu[i][0]);
        var _text = _menu[i][0];

        var _x1;
        var _x2;
        var _y;

        if current_menu_page == menu_pages.controls
        {
            if i <= _menu_length / 2 - 1
            {
                _x1 = _start_x - (line_buffer * 2) - _left_max_width - 30;
                _x2 = _x1 + string_width(_text);

                _y = _start_y + ((sep + _row_height) * i);
            }
            else
            {
                _x1 = _start_x + line_buffer;
                _x2 = _x1 + string_width(_text);

                _y = _start_y + ((sep + _row_height) * (i - _menu_length / 2));
            }
        }
        else
        {
            _x1 = _start_x - line_buffer - string_width(_text);
            _x2 = _start_x - line_buffer;

            _y = _start_y + ((sep + _row_height) * i);
        }

        if mouse_x >= _x1 && mouse_x <= _x2
        && mouse_y >= _y && mouse_y <= _y + _row_height
        {
            _mouse_option = i;
        }
    }

    //mouse selection takes priority
    if _mouse_option != -1 && !menu_waiting_for_key
    {
        current_menu_option = _mouse_option;
    }

    //make sure selection is valid
    if current_menu_option < 0 || current_menu_option >= _menu_length
    {
        current_menu_option = 0;
    }

    //keyboard navigation
    if !menu_waiting_for_key
    {
        if keyboard_check_pressed(vk_down)
        {
            current_menu_option++;

            if current_menu_option >= _menu_length
            {
                current_menu_option = 0;
            }
        }

        if keyboard_check_pressed(vk_up)
        {
            current_menu_option--;

            if current_menu_option < 0
            {
                current_menu_option = _menu_length - 1;
            }
        }
    }

    //selected option
    var _selected = current_menu_option;

    if _selected != -1
    {
        var _type = _menu[_selected][1];
        var _row_height = string_height(_menu[_selected][0]);
        var _y = _start_y + ((sep + _row_height) * _selected);

        var _x = _start_x + line_buffer;

        //handle key rebinding
        if _type == menu_option_type.input
        {
            if lmButton
            {
                menu_waiting_for_key = !menu_waiting_for_key;
            }

            if menu_waiting_for_key
            {
                if keyboard_check_pressed(vk_anykey)
                {
				    var _new_key = keyboard_lastkey;
					var _duplicate = false;

				    //check for existing keybind
				    for (var i = 0; i < array_length(_menu); i++)
				    {
				        if i != _selected
				        && _menu[i][1] == menu_option_type.input
				        && _menu[i][4] == _new_key
				        {
				            _duplicate = true;
				            break;
				        }
				    }

				    //only if not already assigned
				    if !_duplicate
				    {

	                    //save the new key
	                    apply_menu_function(_menu[current_menu_option][2], _new_key);

	                    //update displayed key
	                    menu_option[current_menu_page][_selected][3] =
	                        scr_keytostring(_new_key);

	                    menu_waiting_for_key = false;
						
					} else {
						menu_waiting_for_key = false;
					}
                }
            }
        }

        else
        {
            switch (_type)
            {
                case menu_option_type.button:

                    if acceptKey
                    || lmButton
                    {
                        apply_menu_function(_menu[current_menu_option][2]);
                    }

                break;

                case menu_option_type.shift:

				    var _stored_array = _menu[current_menu_option][3];
				    var _val_to_match = _menu[current_menu_option][4];

				    var _value_index = -1;

				    //find current value
				    for (var i = 0; i < array_length(_stored_array); i++)
				    {
				        if _val_to_match == _stored_array[i][1]
				        {
				            _value_index = i;
				            break;
				        }
				    }

				    if _value_index != -1
				    {
				        var _left_x = _x;
				        var _right_x = _x + string_width(
				            (_value_index > 0) ? "<<" : ""
				        ) + 5 + string_width(_stored_array[_value_index][0]) + 5;

				        var _left_arrow = _value_index > 0;
				        var _right_arrow = _value_index < array_length(_stored_array) - 1;

				        //left vs right arrow hover check
				        if mouse_y >= _y
				        && mouse_y <= _y + _row_height
				        {
				            if _left_arrow
				            && mouse_x >= _left_x
				            && mouse_x <= _left_x + string_width("<<")
				            {
								left_arrow_hover = true;
								right_arrow_hover = false;
								if lmButton
								{
									_value_index--;
								}
				            }
				            else if _right_arrow
				            && mouse_x >= _right_x
				            && mouse_x <= _right_x + string_width(">>")
				            {
								right_arrow_hover = true;
								left_arrow_hover = false;
								if lmButton
								{
									_value_index++;
								}
				            } else {
								left_arrow_hover = false;
								right_arrow_hover = false;
							}
				        } else {
							left_arrow_hover = false;
							right_arrow_hover = false;
						}

				        //keyboard input
				        if keyboard_check_pressed(vk_left) && _left_arrow
				        {
				            _value_index--;
				        }
				        else if keyboard_check_pressed(vk_right) && _right_arrow
				        {
				            _value_index++;
				        }

				        //apply changed value
						apply_menu_function(_menu[current_menu_option][2], _stored_array[_value_index][1]);
				    }

				break;

                case menu_option_type.slider:

                    var _slider_x = _x;
                    var _slider_y = _y + _row_height / 2;

                    var _slider_w = slider_line_width;
					
					var _slider_rad = 5;
					//check hover
					if
					mouse_x >= _slider_x
                    && mouse_x <= _slider_x + _slider_w + _slider_rad
                    && abs(mouse_y - _slider_y) <= 12
					{
						menu_slider_hover = true;
					} else {
						menu_slider_hover = false;
					}
					
                    //start dragging
                    if lmButton
                    && menu_slider_hover
                    {
                        menu_slider_dragging = true;
                    }

					var _app_string = menu_option[current_menu_page][current_menu_option][2];
                    //keyboard adjustment
                    if keyboard_check(vk_left) || keyboard_check(vk_right)
                    {
                        var _value = clamp(_menu[_selected][3], 0, 1);

                        if keyboard_check(vk_left) _value -= 0.01;
                        if keyboard_check(vk_right) _value += 0.01;

                        menu_option[current_menu_page][_selected][3] =
                            _value;
							
						apply_menu_function(_app_string, _value);
                    }

                    //mouse dragging
                    if menu_slider_dragging && mouse_check_button(mb_left)
                    {
                        var _value = clamp((mouse_x - _slider_x) / _slider_w, 0, 1);

                        menu_option[current_menu_page][_selected][3] =
                            _value;
							
						
						apply_menu_function(_app_string, _value);
                    }

                    //stop dragging
                    if mouse_check_button_released(mb_left)
                    {
                        menu_slider_dragging = false;
                    }

                break;
            }
        }
    }
}
else
{
    menu_waiting_for_key = false;
    menu_slider_dragging = false;
}