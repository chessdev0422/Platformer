if menuShowing
{

	//get the camera offsets
	var _cam_x = camera_get_view_x(view_camera[0]);
	var _cam_y = camera_get_view_y(view_camera[0]);
	var _cam_w = camera_get_view_width(view_camera[0]);
	var _cam_h = camera_get_view_height(view_camera[0]);

	var _menu = menu_option[current_menu_page];
	var _menu_length = array_length(_menu);


	//middle line
	var _line_height;
	for(var i = 0; i < _menu_length; i++)
	{
		var _row_height = string_height(_menu[i][0]);
		_line_height = ((sep + _row_height) * i);
	}
	
	//get the line x
	var _lx = _cam_x + (_cam_w/2);
	
	if current_menu_page == menu_pages.controls
	{
		_line_height = _line_height/2;
	}
	
	//get the x and y vals
	var _start_x = _cam_x + (_cam_w/2);
	var _start_y = _cam_y + _cam_h/2 - _line_height/2;
		
	
	
	var _left_max_width = 0;

	//get maximum action widths - left
	for (var i = 0; i < _menu_length; i++)
	{
		var _text_width = string_width(_menu[i][0]);

		if i <= _menu_length/2 - 1
		{
		    _left_max_width = max(_left_max_width, _text_width);
		}
	}
	var _right_max_width = 0;	
	//menu background
	//get maximum right-side action width
	if current_menu_page == menu_pages.controls
	{
	    for (var i = 0; i < _menu_length; i++)
	    {
	        if i > _menu_length/2 - 1
	        {
	            _right_max_width = max(
	                _right_max_width,
	                string_width(_menu[i][0])
	            );
	        }
	    }
	}

	//background bounds
	var _bg_left = infinity;
	var _bg_right = -infinity;

	//calculate bounds for every menu option
	for (var i = 0; i < _menu_length; i++)
	{
	    var _text = _menu[i][0];
	    var _type = _menu[i][1];

	    var _row_height = string_height(_text);
	    var _row_width = string_width(_text);

	    var _x = _start_x + line_buffer;
	    var _y = _start_y + ((sep + _row_height) * i);

	    var _left;
	    var _right;

	    //action text
	    if current_menu_page == menu_pages.controls
	    {
	        if i <= _menu_length/2 - 1
	        {
	            _left = _start_x - (line_buffer * 2) - _left_max_width - 30;
	            _right = _left + _row_width;
	        }
	        else
	        {
	            _left = _start_x + line_buffer;
	            _right = _left + _row_width;

	            _y = _start_y + ((sep + _row_height) * (i - _menu_length/2));
	        }
	    }
	    else
	    {
	        _left = _start_x - line_buffer - _row_width;
	        _right = _start_x - line_buffer;
	    }

	    //include action text
	    _bg_left = min(_bg_left, _left);
	    _bg_right = max(_bg_right, _right);

	    //include additional menu elements
	    switch(_type)
	    {
	        case menu_option_type.button:

	            _bg_left = min(_bg_left, _x - 6);
	            _bg_right = max(_bg_right, _x + 6);

	            break;

	        case menu_option_type.input:

	            var _input_text = _menu[i][3];
	            var _input_x;

	            if i <= _menu_length/2 - 1
	            {
	                _input_x = _start_x - line_buffer - 30;
	            }
	            else
	            {
	                _input_x = _start_x + (line_buffer * 2) + _right_max_width;
	                _y = _start_y + ((sep + _row_height) * (i - _menu_length/2));
	            }

	            _bg_left = min(_bg_left, _input_x);
	            _bg_right = max(
	                _bg_right,
	                _input_x + string_width(_input_text)
	            );

	            break;

	        case menu_option_type.shift:

	            var _stored_array = _menu[i][3];
	            var _val_to_match = _menu[i][4];

	            var _draw_val = "";
	            var _arrow_l = "";
	            var _arrow_r = "";

	            for (var j = 0; j < array_length(_stored_array); j++)
	            {
	                if _val_to_match == _stored_array[j][1]
	                {
	                    _draw_val = _stored_array[j][0];

	                    switch(j)
	                    {
	                        case 0:
	                            _arrow_r = ">>";
	                        break;

	                        case 1:
	                            _arrow_l = "<<";
	                            _arrow_r = ">>";
	                        break;

	                        case 2:
	                            _arrow_l = "<<";
	                        break;
	                    }

	                    break;
	                }
	            }

	            var _shift_width =
	                string_width(_arrow_l)
	                + 5
	                + string_width(_draw_val)
	                + 5
	                + string_width(_arrow_r);

	            _bg_left = min(_bg_left, _x);
	            _bg_right = max(_bg_right, _x + _shift_width);

	            break;

	        case menu_option_type.slider:

	            var _percent_text = "100";

	            var _slider_right =
	                _x + slider_line_width + 10 + string_width(_percent_text);

	            _bg_left = min(_bg_left, _x);
	            _bg_right = max(_bg_right, _slider_right);

	            break;
	    }
	}

	//mirror background if there are no additional right-side elements
	if _bg_right <= _start_x - line_buffer
	{
	    var _width = _start_x - _bg_left;

	    _bg_right = _start_x + _width;
	}

	draw_sprite_stretched(
	    backgroundSpr,
	    0,
	    _bg_left - 4,
	    _cam_y + (_cam_h/2) - (_line_height/2) - 4,
	    (_bg_right - _bg_left) + 8,
	    _line_height + 30 + 8
	);
	
	//get the line height
	var _lh = _line_height + 30;
	
	//get the line y based off the height
	var _ly = _cam_y + (_cam_h/2) - (_line_height/2);
	
	draw_line(_lx, _ly, _lx, _ly + _lh);

	//normal/right side (options)
	switch(current_menu_page)
	{
		case menu_pages.controls:
		
		for (var i = 0; i < _menu_length; i++)
		{
		    var _row_height = string_height(_menu[i][0]);
		    var _text = _menu[i][0];
			var _padding = 30;

		    if i <= _menu_length/2 - 1
		    {
		        //left action
		        draw_set_halign(fa_left);

		        var _rtx = _start_x - (line_buffer*2) - _left_max_width - _padding;
		        var _rty = _start_y + ((sep + _row_height) * i);

		        //hover
		        if mouse_x >= _rtx
		        && mouse_x <= _rtx + string_width(_text)
		        && mouse_y >= _rty
		        && mouse_y <= _rty + _row_height
		        {
		            if !menu_waiting_for_key {current_menu_option = i};
		        }

		        if current_menu_option == i draw_set_colour(c_yellow);

		        draw_text(_rtx, _rty, _text);
		    }
		    else
		    {
		        //right action
		        draw_set_halign(fa_left);

		        var _rtx = _start_x + line_buffer;
		        var _rty = _start_y + ((sep + _row_height) * (i - _menu_length/2));

		        //hover
		        if mouse_x >= _rtx
		        && mouse_x <= _rtx + string_width(_text)
		        && mouse_y >= _rty
		        && mouse_y <= _rty + _row_height
		        {
		            if !menu_waiting_for_key {current_menu_option = i};
		        }

		        if current_menu_option == i draw_set_colour(c_yellow);

		        draw_text(_rtx, _rty, _text);
		    }

		    draw_set_halign(fa_left);
		    draw_set_colour(c_white);
		}

		break;
		
		case menu_pages.audio:
		case menu_pages.main:
		case menu_pages.graphics:
		case menu_pages.difficulty:
		case menu_pages.settings:

		for(var i = 0; i < _menu_length; i++)
		{
			var _row_height = string_height(_menu[i][0]);
	
			//set alignment
			draw_set_halign(fa_right);
			//draw text
			var _rtx = _start_x - line_buffer;
			var _rty = _start_y + ((sep + _row_height )* i);
			var _text = _menu[i][0];
			
			//hover check
			if mouse_x >= _rtx - string_width(_text)
			&& mouse_x <= _rtx
			&& mouse_y >= _rty
			&& mouse_y <= _rty + _row_height
			{
			    if !menu_waiting_for_key {current_menu_option = i};
			}
			
			if current_menu_option == i {draw_set_colour(c_yellow);};
			
			//draw text
			draw_text(_rtx, _rty, _text)
			//reset
			draw_set_halign(fa_left);
			
			draw_set_colour(c_white);
		}
	}
	
	
	//left side (changed values)
	for (var i = 0; i < _menu_length; i++)
	{
		var _option_type = _menu[i][1];
		var _row_height = string_height(_menu[i][0]);
		
		//set alignment
		draw_set_halign(fa_left);
		//draw text
		var _x = _start_x + line_buffer;
		var _y = _start_y + ((sep + _row_height )* i);
		
		switch(_option_type)
		{	
			case menu_option_type.action:
				if current_menu_option == i && (lmButton || acceptKey)
				{
					var _string = menu_option[current_menu_page][i][2]; 
					apply_menu_function(_string);
				}
			break;
			case menu_option_type.page_transfer:
				if current_menu_option == i && (lmButton || acceptKey)
				{
					var _string = menu_option[current_menu_page][i][2]; 
					var _page = menu_option[current_menu_page][i][3];
					apply_menu_function(_string, _page);
					//show_debug_message(current_menu_page);
				}
			break;
			case menu_option_type.button:

			    var _value = _menu[i][4];
			    var _outlined = !_value;

			    var _by = _y + _row_height/2;
			    var _button_rad = 5;

			    //hover check
			    if point_distance(mouse_x, mouse_y, _x, _by) <= _button_rad + 3
			    {
			        if !menu_waiting_for_key {current_menu_option = i};
			    }

			    var _ic = c_white;
			    var _oc = c_black;

			    if _outlined
			    {
			        _ic = c_dkgrey;
			    }

			    draw_set_colour(_oc);
			    draw_circle(_x, _by, _button_rad + 1, false);

			    draw_set_colour(_ic);
			    draw_circle(_x, _by, _button_rad, _outlined);

			    draw_set_colour(c_white);

			break;
			case menu_option_type.input:

			    var _text = _menu[i][3];
			    var _padding = 30;
			    var _input_x;

				if menu_waiting_for_key && current_menu_option == i
				{
				    draw_set_color(c_orange);
				}
				else
				{
				    draw_set_color(c_white);
				}

			    if i <= _menu_length/2 - 1
			    {
			        draw_set_halign(fa_left);
					_input_x = _start_x - line_buffer - _padding;
			        draw_text(
			            _start_x - line_buffer - _padding,
			            _y,
			            _text
			        );
					//hover check
				    if mouse_x >= _input_x
				    && mouse_x <= _input_x + string_width(_text)
				    && mouse_y >= _y
				    && mouse_y <= _y + _row_height
				    {
				        if !menu_waiting_for_key {current_menu_option = i};
					}
			    }
			    else
			    {
			        draw_set_halign(fa_left);
					_input_x =  _start_x + (line_buffer*2) + _right_max_width;
			        draw_text(
			            _start_x + (line_buffer*2) + _right_max_width,
			            _start_y + ((sep + _row_height) * (i - _menu_length/2)),
			            _text
			        );
					
					//hover check
				    if mouse_x >= _input_x
				    && mouse_x <= _input_x + string_width(_text)
				    && mouse_y >= _start_y + ((sep + _row_height) * (i - _menu_length/2))
				    && mouse_y <= _start_y + ((sep + _row_height) * (i - _menu_length/2)) + _row_height
				    {
				        if !menu_waiting_for_key {current_menu_option = i};
					}
			    }
					
			    draw_set_colour(c_white);

			break;

			case menu_option_type.shift:

			    var _val_to_match = _menu[i][4];
			    var _stored_array = _menu[i][3];

			    var _draw_val = "";
			    var _arrow_l = "";
			    var _arrow_r = "";

			    //find current value
			    for (var j = 0; j < array_length(_stored_array); j++)
			    {
			        if _val_to_match == _stored_array[j][1]
			        {
			            _draw_val = _stored_array[j][0];

			            switch(j)
			            {
			                case 0:
			                    _arrow_r = ">>";
			                break;

			                case 1:
			                    _arrow_l = "<<";
			                    _arrow_r = ">>";
			                break;

			                case 2:
			                    _arrow_l = "<<";
			                break;
			            }

			            break;
			        }
			    }

			    var _value_width = string_width(_draw_val);

			    var _left_x = _x;
			    var _right_x = _x + string_width(_arrow_l) + 5 + _value_width + 5;

			    //hover check
			    if mouse_y >= _y && mouse_y <= _y + _row_height
			    {
			        if mouse_x >= _left_x
			        && mouse_x <= _left_x + string_width(_arrow_l)
			        && _arrow_l != ""
			        {
			            if !menu_waiting_for_key {current_menu_option = i};
			        }

			        if mouse_x >= _right_x
			        && mouse_x <= _right_x + string_width(_arrow_r)
			        && _arrow_r != ""
			        {
			            if !menu_waiting_for_key {current_menu_option = i};
			        }
			    }
				
			    //draw left arrow
				if left_arrow_hover draw_set_colour(c_orange);
				
			    draw_text(_x, _y, _arrow_l);

				draw_set_colour(c_white);

			    //draw value
			    draw_text(_x + string_width(_arrow_l) + 5, _y, _draw_val);

				if right_arrow_hover draw_set_colour(c_orange);
				
			    //draw right arrow
			    draw_text(_right_x, _y, _arrow_r);
				
				draw_set_colour(c_white);

			break;
			case menu_option_type.slider:

		    var _sy = _y + _row_height / 2;

		    var _slider_x = _x;
		    var _slider_w = slider_line_width;

		    var _circ_perc = clamp(_menu[i][3], 0, 1);

		    var _slider_rad = 5;
			
		    //hover check
		    if mouse_x >= _slider_x
		    && mouse_x <= _slider_x + _slider_w + _slider_rad
		    && abs(mouse_y - _sy) <= 12
		    {
		        if !menu_waiting_for_key {current_menu_option = i};
		    }

		    //slider line
		    draw_line(
		        _slider_x,
		        _sy,
		        _slider_x + _slider_w,
		        _sy
		    );

			//change color
			if (menu_slider_hover && current_menu_option == i) || 
			((keyboard_check(vk_left) || keyboard_check(vk_right)) && current_menu_option == i)
			{
				draw_set_colour(c_orange);
			}

		    //slider circle
		    draw_circle(
		        _slider_x + (_slider_w * _circ_perc),
		        _sy,
		        _slider_rad,
		        false
		    );
	
			draw_set_colour(c_white);
			
		    //percentage text
		    var _percent_text = string(round(_circ_perc * 100));

		    draw_text(
		        _slider_x + _slider_w + 10,
		        _y,
		        _percent_text
		    );

		break;
		}
		
		//reset
		draw_set_halign(fa_left);
	}
}