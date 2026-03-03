logo_sprite         = spr_logo;

PHASE_FADE_IN       = 0;
PHASE_AMBIENT       = 1;
PHASE_CLASH         = 2;
PHASE_LOGO_REVEAL   = 3;
PHASE_FADE_OUT      = 4;
PHASE_DONE          = 5;

phase               = PHASE_FADE_IN;
phase_timer         = 0;

fade_in_duration    = 60;
ambient_duration    = 90;
clash_duration      = 50;
logo_duration       = 150;
fade_out_duration   = 90;

overlay_alpha       = 1.0;
overlay_color       = c_black;

clash_flash_alpha   = 0.0;
clash_flash_color   = make_color_rgb(0, 180, 255);
clash_triggered     = false;

logo_alpha          = 0.0;
logo_x              = room_width  / 2;
logo_y              = room_height / 2;
logo_scale          = 1.0;

shake_magnitude     = 0;
shake_x             = 0;
shake_y             = 0;

repeat (60) {
    var _p = instance_create_layer(
        random(room_width),
        random(room_height),
        "Instances",
        obj_ink_particle
    );
    _p.y_offset = random(room_height);
}