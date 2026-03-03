switch (phase) {

    case 0: // fade in
        overlay_alpha -= 0.03;
        if (overlay_alpha <= 0) {
            overlay_alpha = 0;
            phase = 1;
        }
    break;

    case 1: // typing
        type_timer++;
        sound_cooldown--;
        cursor_timer++;
        if (cursor_timer > 20) {
            cursor_timer = 0;
            cursor_visible = !cursor_visible;
        }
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
                phase = 2;
            }
        }
    break;

    case 2: // hold
        hold_timer++;
        if (hold_timer >= hold_duration) {
            phase = 3;
        }
    break;

    case 3: // done
        global.menu_reveal = true;
        instance_destroy();
    break;
}