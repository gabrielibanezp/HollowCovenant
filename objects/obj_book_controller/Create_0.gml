// -----------------------------------------------
// 5 TARGET NAMES
// -----------------------------------------------
target_names = [
    "LUST      —  Caelia Dorne",
    "GLUTTONY  —  Mara Voss",
    "SLOTH     —  Vayne Rell",
    "GREED     —  Dorian Crest",
    "ENVY      —  Lirien Ashveil"
];
target_count    = 5;
target_selected = 0;

// Sin colors
sin_colors = [
    make_color_rgb(200, 60,  120),
    make_color_rgb(180, 120, 40),
    make_color_rgb(80,  140, 180),
    make_color_rgb(200, 170, 40),
    make_color_rgb(60,  160, 80),
];

// -----------------------------------------------
// BOOK STATE
// -----------------------------------------------
STATE_FADEIN  = 0;
STATE_CLOSED  = 1;
STATE_OPENING = 2;
STATE_OPEN    = 3;
STATE_CLOSING = 4;
STATE_FADEOUT = 5;

// Langsung opening saat masuk dari menu
state         = STATE_FADEIN;
start_open    = true; // langsung buka tanpa perlu tekan SPACE

// -----------------------------------------------
// BOOK ANIMATION
// -----------------------------------------------
book_x            = room_width  / 2;
book_y            = room_height / 2;
book_scale        = 0.0;
book_target_scale = 2.5;
book_alpha        = 0.0;

open_timer        = 0;
open_duration     = 40;

float_offset      = 0;
float_speed       = 0.03;

// -----------------------------------------------
// OVERLAY / FADE
// -----------------------------------------------
overlay_alpha = 1.0;
fade_out      = false;
goto_room     = -1;

// -----------------------------------------------
// INPUT
// -----------------------------------------------
input_cd      = 0;

// -----------------------------------------------
// NAMES
// -----------------------------------------------
names_alpha   = 0.0;
names_visible = false;

// -----------------------------------------------
// SELECTION
// -----------------------------------------------
back_selected = false;
selected_row  = 0; // 0-4 = target, 5 = back
// BGM
audio_stop_all();
audio_play_sound(snd_bgm_book, 1, true);