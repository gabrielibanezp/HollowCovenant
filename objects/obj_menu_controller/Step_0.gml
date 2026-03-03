// TYPEWRITER logic
if (tw_phase < 3) {
    switch (tw_phase) {
        case 0:
            tw_overlay -= 0.03;
            if (tw_overlay <= 0) { tw_overlay = 0; tw_phase = 1; }
        break;
        case 1:
            type_timer++;
            sound_cooldown--;
            cursor_timer++;
            if (cursor_timer > 20) { cursor_timer = 0; cursor_visible = !cursor_visible; }
            if (type_timer >= type_delay) {
                type_timer = 0;
                if (char_index < string_length(full_text)) {
                    char_index++;
                    displayed_text = string_copy(full_text, 1, char_index);
                    var _ch = string_char_at(full_text, char_index);
                    if (_ch != " " && _ch != "\n" && sound_cooldown <= 0) {
                        audio_play_sound(snd_typewriter_key, 1, false);
                        call_later(12, time_source_units_frames, function() {
                            audio_play_sound(snd_typewriter_key, 1, false);
                        });
                        sound_cooldown = 8;
                    }
                } else {
                    text_done = true;
                    tw_phase = 2;
                }
            }

            // SKIP
            if (keyboard_check_pressed(vk_space)) {
    tw_phase           = 3;
    global.menu_reveal = true;
    audio_play_sound(snd_menu_transition, 1, false);
}
        break;
        case 2:
            hold_timer++;
            if (hold_timer >= hold_duration) { tw_phase = 3; global.menu_reveal = true; }
        break;
    }
    exit;
}
switch (state) {

    case STATE_HIDDEN:
        if (global.menu_reveal) {
            state = STATE_ANIMATING;
        }
    break;

    case STATE_ANIMATING:
    top_panel_y = lerp(top_panel_y, top_target, panel_speed);
    bot_panel_y = lerp(bot_panel_y, bot_target, panel_speed);
    if (abs(top_panel_y - top_target) < 1 && abs(bot_panel_y - bot_target) < 1) {
        top_panel_y   = top_target;
        bot_panel_y   = bot_target;
        panels_landed = true;
        state         = STATE_MENU;
        menu_visible  = true;
        audio_play_sound(snd_menu_transition, 1, false); // suara pas panel landing
    }
break;

    case STATE_MENU:
        menu_alpha = lerp(menu_alpha, 1.0, 0.06);
        deco_alpha = lerp(deco_alpha, 1.0, 0.04);
        input_cooldown--;

        if (input_cooldown <= 0) {
            if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
                menu_selected = (menu_selected - 1 + menu_count) mod menu_count;
                input_cooldown = 10;
            }
            if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
                menu_selected = (menu_selected + 1) mod menu_count;
                input_cooldown = 10;
            }
            if (keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space)) {
                menu_execute(menu_selected);
            }
        }
    break;
}