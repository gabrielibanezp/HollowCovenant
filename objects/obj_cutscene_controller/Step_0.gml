phase_timer++;

shake_magnitude = lerp(shake_magnitude, 0, 0.18);
shake_x = random_range(-shake_magnitude, shake_magnitude);
shake_y = random_range(-shake_magnitude, shake_magnitude);

clash_flash_alpha = lerp(clash_flash_alpha, 0, 0.08);

if (phase != PHASE_FADE_OUT && phase != PHASE_DONE) {
    if (irandom(3) == 0) {
        instance_create_layer(
            random(room_width),
            -10,
            "Instances",
            obj_ink_particle
        );
    }
}

switch (phase) {

    case PHASE_FADE_IN:
        overlay_alpha = lerp(overlay_alpha, 0.0, 0.04);
        if (phase_timer >= fade_in_duration) {
            overlay_alpha = 0.0;
            phase         = PHASE_AMBIENT;
            phase_timer   = 0;
        }
    break;

    case PHASE_AMBIENT:
        if (phase_timer >= ambient_duration) {
            phase       = PHASE_CLASH;
            phase_timer = 0;
        }
    break;

    case PHASE_CLASH:
        if (!clash_triggered) {
            clash_triggered   = true;
            clash_flash_alpha = 1.0;
            shake_magnitude   = 14;
            var _cx = room_width  / 2;
            var _cy = room_height / 2;
            repeat (30) {
                var _p = instance_create_layer(_cx, _cy, "Instances", obj_ink_particle);
                _p.spd   = random_range(1.5, 5.0);
                _p.dir   = random(360);
                _p.alpha = 1.0;
                _p.size  = random_range(3, 9);
            }
        }
        if (phase_timer >= clash_duration) {
            phase       = PHASE_LOGO_REVEAL;
            phase_timer = 0;
        }
    break;

    case PHASE_LOGO_REVEAL:
        logo_alpha = lerp(logo_alpha, 1.0, 0.05);
        logo_scale = lerp(logo_scale, 1.0, 0.06);
        if (phase_timer >= logo_duration) {
            phase       = PHASE_FADE_OUT;
            phase_timer = 0;
        }
    break;

    case PHASE_FADE_OUT:
        overlay_alpha = lerp(overlay_alpha, 1.0, 0.04);
        logo_alpha    = lerp(logo_alpha, 0.0, 0.05);
        if (phase_timer >= fade_out_duration) {
            phase = PHASE_DONE;
        }
    break;

    case PHASE_DONE:
        room_goto(rm_menu);
    break;
}