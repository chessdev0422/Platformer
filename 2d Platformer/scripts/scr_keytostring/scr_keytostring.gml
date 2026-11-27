function scr_keytostring(_key) {
    //if already a string, return formatted in uppercase
    if (is_string(_key)) {
        return string_upper(string_copy(_key, 1, 6));
    }

    //mouse buttons
    switch (_key) {
        case mb_left:   return "R-M";
        case mb_right:  return "L-M";
        case mb_middle: return "M-M";
    }

    //keyboard keys
    switch (_key) {
        //basic
        case vk_left:        return "LEFT";
        case vk_right:       return "RIGHT";
        case vk_up:          return "UP";
        case vk_down:        return "DOWN";
        case vk_space:       return "SPACE";
        case vk_enter:
        case vk_return:      return "ENTER";
        case vk_escape:      return "ESC";
        case vk_shift:       return "SHIFT";
        case vk_control:     return "CTRL";
        case vk_alt:         return "ALT";
        case vk_backspace:   return "BACK";
        case vk_tab:         return "TAB";
        case vk_home:        return "HOME";
        case vk_end:         return "END";
        case vk_delete:      return "DEL";
        case vk_insert:      return "INS";
        case vk_pageup:      return "PGUP";
        case vk_pagedown:    return "PGDN";
        case vk_printscreen: return "PRTSC";

        //punctuation
        case 189: return "MINUS";
		case 187: return "EQUAL";
		case 219: return "LBRACK";
		case 221: return "RBRACK";
		case 220: return "BSLASH";
		case 186: return "SEMIC";
		case 222: return "APOSTR";
		case 188: return "COMMA";
		case 190: return "PERIOD";
		case 191: return "SLASH";
		case 192: return "TILDE";

        //function keys
        case vk_f1:  return "F1";
        case vk_f2:  return "F2";
        case vk_f3:  return "F3";
        case vk_f4:  return "F4";
        case vk_f5:  return "F5";
        case vk_f6:  return "F6";
        case vk_f7:  return "F7";
        case vk_f8:  return "F8";
        case vk_f9:  return "F9";
        case vk_f10: return "F10";
        case vk_f11: return "F11";
        case vk_f12: return "F12";

        //numpad
        case vk_numpad0:  return "NUM0";
        case vk_numpad1:  return "NUM1";
        case vk_numpad2:  return "NUM2";
        case vk_numpad3:  return "NUM3";
        case vk_numpad4:  return "NUM4";
        case vk_numpad5:  return "NUM5";
        case vk_numpad6:  return "NUM6";
        case vk_numpad7:  return "NUM7";
        case vk_numpad8:  return "NUM8";
        case vk_numpad9:  return "NUM9";
        case vk_divide:   return "NUM/";
        case vk_multiply: return "NUM*";
        case vk_subtract: return "NUM-";
        case vk_add:      return "NUM+";
        case vk_decimal:  return "NUM.";

        default:
            //standard character keys (letters and numbers only)
            if (_key >= ord("A") && _key <= ord("Z")) {
                return chr(_key);
            }

            if (_key >= ord("0") && _key <= ord("9")) {
                return chr(_key);
            }

            return "UNKN";
    }
}