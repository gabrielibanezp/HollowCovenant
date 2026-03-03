input_cd--;
float_offset = sin(current_time * float_speed) * 6;
switch (state) {
    
    // === FADE IN ===
    case STATE_FADEIN:
        overlay_alpha = max(0, overlay_alpha - 0.03);
        book_alpha    = lerp(book_alpha, 1.0, 0.05);
        book_scale    = lerp(book_scale, 0.85, 0.07);
        if (overlay_alpha <= 0) {
            state = STATE_CLOSED;
        }
    break;
    
    // === BUKU TERTUTUP — tunggu input ===
    case STATE_CLOSED:
        book_scale = lerp(book_scale, 0.85, 0.07);
        if (input_cd <= 0) {
            if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_return)) {
                state      = STATE_OPENING;
                open_timer = 0;
                input_cd   = 15;
            }
        }
    break;
    
    // === ANIMASI BUKA ===
    case STATE_OPENING:
        open_timer++;
        var _t = open_timer / open_duration;
        book_scale = lerp(book_scale, book_target_scale, 0.08);
        if (open_timer >= open_duration) {
            state         = STATE_OPEN;
            names_visible = true;
        }
    break;
    
    // === BUKU TERBUKA — player pilih ===
    case STATE_OPEN:
        book_scale  = lerp(book_scale, book_target_scale, 0.06);
        names_alpha = lerp(names_alpha, 1.0, 0.06);
        if (input_cd <= 0) {
            if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
                selected_row = (selected_row - 1 + (target_count + 1)) mod (target_count + 1);
                input_cd = 10;
            }
            if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
                selected_row = (selected_row + 1) mod (target_count + 1);
                input_cd = 10;
            }
            if (keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space)) {
                input_cd = 15;
                if (selected_row == target_count) {
                    // BACK TO MENU
                    state     = STATE_CLOSING;
                    goto_room = rm_menu;
                } else {
                    // PILIH TARGET
                    global.selected_target = selected_row;
                    state = STATE_CLOSING;
                    switch (selected_row) {
                        case 3: goto_room = rm_dorian; break;
                        default: goto_room = rm_menu; break;
                    }
                }
            }
        }
    break;
    
    // === ANIMASI TUTUP ===
    case STATE_CLOSING:
        names_alpha   = max(0, names_alpha - 0.08);
        book_scale    = lerp(book_scale, 0.7, 0.08);
        book_alpha    = lerp(book_alpha, 0.0, 0.05);
        overlay_alpha = min(1, overlay_alpha + 0.04);
        if (overlay_alpha >= 1) {
            state = STATE_FADEOUT;
        }
    break;
    
    // === FADE OUT → GOTO ROOM ===
    case STATE_FADEOUT:
        if (goto_room != -1) {
            audio_stop_all();
            room_goto(goto_room);
        }
    break;
    
}