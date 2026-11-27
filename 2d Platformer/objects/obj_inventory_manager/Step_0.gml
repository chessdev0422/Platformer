scr_get_controls();

if keyboard_check_pressed(ord("P"))
{
	inventory_add(global.item_list.Wood, 99);
	inventory_add(global.item_list.Chocolate_Bar, 1);
}

if keyboard_check_pressed(ord("O")) && pos != -1
{
	inventory_remove(pos, 3);
}

if keyboard_check_pressed(ord("E"))
{
    inventory_select_tab(selectedTab + 1);
}

if keyboard_check_pressed(ord("Q"))
{
    inventory_select_tab(selectedTab - 1);
}


if invKey && (!global.paused || (global.paused && invShowing))
{
	invShowing = !invShowing;
	global.paused = !global.paused;
}

//debugging
/*
show_debug_message(global.inventory);

show_debug_message(invAnims);
*/


//timers-------/
if descBufferTimer > 0
{
	descBufferTimer--;
}

if otherShowing == noone
{
	//find the boundaries of the current category
	var _inv = global.inventory;
	var _inv_length = array_length(_inv);
	var _tab_start = -1;
	var _tab_end = -1;

	for (var i = 0; i < _inv_length; i++)
	{
	    if (_inv[i].category == selectedTab)
	    {
	        if (_tab_start == -1)
	        {
	            _tab_start = i;
	        }

	        _tab_end = i;
	    }
	}

	//only navigate if the category has items
	if (_tab_start != -1)
	{
	    //current page boundaries (actual inventory indices)
	    var _page_start = _tab_start + currentPage * maxItemsBeforeNextPage;
	    var _page_end = min(_page_start + maxItemsBeforeNextPage - 1, _tab_end);

	    //keyboard navigation
	    var _move = 0;

	    if (keyboard_check_pressed(vk_right)) _move = 1;
	    if (keyboard_check_pressed(vk_left))  _move = -1;
	    if (keyboard_check_pressed(vk_down))  _move = invSlotsWidth;
	    if (keyboard_check_pressed(vk_up))    _move = -invSlotsWidth;

	   if (_move != 0)
		{
		    var _target = pos + _move;

		    var _slot = pos - _page_start;
		    var _row = _slot div invSlotsWidth;
		    var _col = _slot mod invSlotsWidth;

		    //up/down navigation
		    if (_move == invSlotsWidth || _move == -invSlotsWidth)
		    {
		        var _target_row = _row + sign(_move);

		        var _target_slot = _target_row * invSlotsWidth + _col;
		        var _items_on_page = _page_end - _page_start + 1;

		        //check whether the destination row and column exist
		        if (_target_slot >= 0 && _target_slot < _items_on_page)
		        {
		            _target = _page_start + _target_slot;
		        }
		        else
		        {
		            _target = pos; //lock pos where it is currently
		        }
		    }
		    else
		    {
		        //left/right navigation
		        if (_target > _page_end)
		        {
		            _target = _page_end + 1;
		        }

		        if (_target < _page_start)
		        {
		            _target = _page_start - 1;
		        }
		    }

		    //clamp between categories
		    _target = clamp(_target, _tab_start, _tab_end);

		    //update page and actual inventory index
		    currentPage = (_target - _tab_start) div maxItemsBeforeNextPage;

		    pos = _target;
		}
	}
} else {
	var _os = otherShowing;
    var _inv = _os.inv;
    var _inv_length = array_length(_inv);

    //count valid items and find current display position
    var _count = 0;
    var _displayPos = 0;

    for (var i = 0; i < _inv_length; i++)
    {
        if (_inv[i] == -1) continue;

        if (i == pos)
        {
            _displayPos = _count;
        }

        _count++;
    }

    var _maxPages = max(1, ceil(_count / _os.invSlotsHeight));

    _os.currentMaxPage = _maxPages;

    if (_count > 0)
    {
        //initialize selection if necessary
        if (_displayPos == -1)
        {
            _displayPos = _os.currentPage * _os.invSlotsHeight;
            pos = other_get_index(_os, _displayPos);
        }

        var _target = _displayPos;

        //keyboard navigation
        if (keyboard_check_pressed(vk_down))
        {
            _target++;
        }

        if (keyboard_check_pressed(vk_up))
        {
            _target--;
        }

        //clamp to shop inventory boundaries
        _target = clamp(_target, 0, _count - 1);

        //update page automatically
        _os.currentPage = _target div _os.invSlotsHeight;

        //convert back to actual inventory index
        pos = other_get_index(_os, _target);
		
		if keyboard_check_pressed(vk_right)
		{
			other_select_page(_os, _os.currentPage + 1);
		} 
		
		if keyboard_check_pressed(vk_left)
		{
			other_select_page(_os, _os.currentPage - 1);
		}
    }
}