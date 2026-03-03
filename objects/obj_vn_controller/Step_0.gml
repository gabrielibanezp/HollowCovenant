input_cd--;
// Darkness pulse
dark_pulse += 0.05;
// Fade in dari hitam
if (!fade_out && overlay_alpha > 0) {
    overlay_alpha = max(0, overlay_alpha - 0.03);
}
// Fade out → next room
if (fade_out) {
    overlay_alpha = min(1, overlay_alpha + 0.03);
    kael_alpha    = max(0, kael_alpha  - 0.03);
    seran_alpha   = max(0, seran_alpha - 0.03);
    dark_alpha    = max(0, dark_alpha  - 0.03);
    box_alpha     = max(0, box_alpha   - 0.05);
    if (overlay_alpha >= 1) {
        audio_stop_all(); // ← stop BGM sebelum pindah room
        room_goto(rm_book);
    }
}
switch (state) {
    case STATE_INTRO:
        intro_timer++;
        kael_y  = lerp(kael_y,  kael_target_y,  0.08);
        seran_y = lerp(seran_y, seran_target_y, 0.08);
        dark_y  = lerp(dark_y,  dark_target_y,  0.06);
        kael_alpha  = lerp(kael_alpha,  1.0, 0.05);
        seran_alpha = lerp(seran_alpha, 1.0, 0.05);
        if (intro_timer > 40) {
            dark_alpha = lerp(dark_alpha, 1.0, 0.04);
        }
        if (intro_timer >= intro_duration) {
            state     = STATE_DIALOG;
            box_alpha = 0;
            vn_load_dialog(dialog_index);
        }
    break;
    case STATE_DIALOG:
        box_alpha = lerp(box_alpha, 1.0, 0.1);
        // Typewriter
        if (!text_done) {
            type_timer++;
            if (type_timer >= type_delay) {
                type_timer = 0;
                if (char_index < string_length(full_text)) {
                    char_index++;
                    displayed_text = string_copy(full_text, 1, char_index);
                } else {
                    text_done = true;
                }
            }
        }
        // Input
        if (input_cd <= 0) {
            if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_return)) {
                input_cd = 8;
                if (!text_done) {
                    displayed_text = full_text;
                    char_index     = string_length(full_text);
                    text_done      = true;
                } else {
                    dialog_index++;
                    if (dialog_index >= dialog_count) {
                        state    = STATE_ENDING;
                        fade_out = true;
                    } else {
                        vn_load_dialog(dialog_index);
                    }
                }
            }
        }
        // Darkness hilang setelah dialog index 23
        if (dialog_index >= 24 && !darkness_gone) {
            darkness_gone = true;
        }
        if (darkness_gone) {
            dark_alpha = max(0, dark_alpha - 0.02);
        }
        // DIM/BRIGHT per karakter
        var _spk = current_char;
        var _kt  = (_spk == CHAR_KAEL     || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        var _st  = (_spk == CHAR_SERAN    || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        var _dt  = (_spk == CHAR_DARKNESS || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        if (!darkness_gone) {
            kael_alpha  = lerp(kael_alpha,  _kt, 0.08);
            seran_alpha = lerp(seran_alpha, _st, 0.08);
            dark_alpha  = lerp(dark_alpha,  _dt, 0.08);
        } else {
            kael_alpha  = lerp(kael_alpha,  _kt, 0.08);
            seran_alpha = lerp(seran_alpha, _st, 0.08);
        }
    break;
    case STATE_ENDING:
        // ditangani fade_out di atas
    break;
}