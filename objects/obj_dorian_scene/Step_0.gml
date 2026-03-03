input_cd--;
// Fade in overlay
if (!fade_out && overlay_alpha > 0) {
    overlay_alpha = max(0, overlay_alpha - 0.025);
}
// Fade out → rm_book
if (fade_out) {
    overlay_alpha   = min(1, overlay_alpha + 0.03);
    dorian_alpha    = max(0, dorian_alpha  - 0.03);
    seran_alpha     = max(0, seran_alpha   - 0.03);
    penagih_alpha   = max(0, penagih_alpha - 0.03);
    box_alpha       = max(0, box_alpha     - 0.05);
    if (overlay_alpha >= 1) {
        audio_stop_all(); // ← stop BGM
        room_goto(rm_book);
    }
}
switch (state) {
    // === FADE IN + KARAKTER MUNCUL ===
    case STATE_FADEIN:
        intro_timer++;
        dorian_draw_y  = lerp(dorian_draw_y,  dorian_y,  0.07);
        seran_draw_y   = lerp(seran_draw_y,   seran_y,   0.07);
        dorian_alpha   = lerp(dorian_alpha,   1.0, 0.04);
        seran_alpha    = lerp(seran_alpha,    1.0, 0.04);
        if (overlay_alpha <= 0 && intro_timer > 60) {
            state     = STATE_DIALOG;
            box_alpha = 0;
            dorian_scene_load(dialog_index);
        }
    break;
    // === DIALOG ===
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
                        state    = STATE_FADEOUT;
                        fade_out = true;
                    } else {
                        dorian_scene_load(dialog_index);
                    }
                }
            }
        }
        // DIM/BRIGHT
        var _spk     = current_char;
        var _dt      = (_spk == CHAR_DORIAN  || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        var _st      = (_spk == CHAR_SERAN   || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        var _pt      = (_spk == CHAR_PENAGIH || _spk == CHAR_NARASI) ? BRIGHT_ALPHA : DIM_ALPHA;
        dorian_alpha  = lerp(dorian_alpha,  _dt, 0.08);
        seran_alpha   = lerp(seran_alpha,   _st, 0.08);
        if (penagih_visible) {
            penagih_draw_y = lerp(penagih_draw_y, penagih_y, 0.08);
            penagih_alpha  = lerp(penagih_alpha, _pt, 0.08);
        } else {
            penagih_alpha  = lerp(penagih_alpha, 0.0, 0.08);
            penagih_draw_y = lerp(penagih_draw_y, room_height + 20, 0.06);
        }
    break;
    case STATE_FADEOUT:
        // ditangani fade_out di atas
    break;
}