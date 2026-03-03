// -----------------------------------------------
// KARAKTER CONSTANTS
// -----------------------------------------------
CHAR_NONE     = 0;
CHAR_DARKNESS = 1;
CHAR_KAEL     = 2;
CHAR_SERAN    = 3;
CHAR_NARASI   = 4;

// -----------------------------------------------
// EKSPRESI CONSTANTS
// -----------------------------------------------
EXP_NORMAL    = 0;
EXP_TALKING   = 1;
EXP_ANGRY     = 2;
EXP_SERIOUS   = 3;
EXP_THINKING  = 4;
EXP_SHOCKED   = 5;
EXP_SAD       = 6;
EXP_SMIRK     = 7;
EXP_DETERMINED = 8;

// Darkness frame
DARK_DEFAULT  = 1;
DARK_EXPAND   = 2;
DARK_PURPLE   = 3;
DARK_INTENSE  = 4;

// -----------------------------------------------
// POSISI KARAKTER
// -----------------------------------------------
kael_x          = room_width * 0.22;
kael_y          = room_height + 20;
seran_x         = room_width * 0.78;
seran_y         = room_height + 20;
dark_x          = room_width * 0.5;
dark_y          = room_height * 0.28;

kael_target_y   = room_height - 160;
seran_target_y  = room_height - 160;
dark_target_y   = room_height * 0.28;

// Alpha
kael_alpha      = 0.0;
seran_alpha     = 0.0;
dark_alpha      = 0.0;
DIM_ALPHA       = 0.35;
BRIGHT_ALPHA    = 1.0;

// Scale
kael_scale      = 0.85;
seran_scale     = 0.85;
dark_scale      = 0.75;

// Ekspresi aktif saat ini
kael_sprite     = spr_kael_normal;
seran_sprite    = spr_seran_normal;
dark_frame      = DARK_DEFAULT;

// -----------------------------------------------
// DARKNESS PULSE
// -----------------------------------------------
dark_pulse      = 0;

// -----------------------------------------------
// DIALOG LIST
// Format: [CHAR_ID, "Nama", "Teks", KAEL_EXP, SERAN_EXP, DARK_FRAME]
// -----------------------------------------------
dialog_list = [
    // BAGIAN 1 — INTRO & DARKNESS MUNCUL
    [CHAR_NARASI,   "", "[ Seran dan Kael berdiri di tepi palung. Tidak saling bicara. Ini bukan pertama kali mereka di sini — tapi beratnya selalu sama. ]",
        EXP_SERIOUS, EXP_NORMAL, DARK_DEFAULT],

    [CHAR_NARASI,   "", "[ Dari bawah, aura hitam bergerak naik. Pelan. Seperti kabut yang punya kesadaran. ]",
        EXP_SERIOUS, EXP_SERIOUS, DARK_EXPAND],

    [CHAR_DARKNESS, "DARKNESS", "\"Kalian sudah lama menunggu.\"",
        EXP_NORMAL, EXP_SERIOUS, DARK_EXPAND],

    [CHAR_KAEL,     "KAEL", "\"Kami tidak menunggu. Kami siap sejak dulu.\"",
        EXP_SERIOUS, EXP_NORMAL, DARK_DEFAULT],

    [CHAR_DARKNESS, "DARKNESS", "\"Kekuatanku masih terkunci. Tubuhku masih hancur. Tapi aku sudah cukup sadar untuk bergerak sekarang.\"",
        EXP_NORMAL, EXP_THINKING, DARK_PURPLE],

    [CHAR_NARASI,   "", "[ Jeda panjang. Aura berdenyut — seperti jantung yang berdetak sangat lambat. ]",
        EXP_NORMAL, EXP_THINKING, DARK_PURPLE],

    [CHAR_DARKNESS, "DARKNESS", "\"Aku butuh tujuh. Tujuh dosa. Tujuh pemegang senjata. Setiap senjata yang diambil — aku semakin kuat. Semakin nyata.\"",
        EXP_SHOCKED, EXP_SERIOUS, DARK_INTENSE],

    [CHAR_KAEL,     "KAEL", "\"Dan kami yang memulainya.\"",
        EXP_DETERMINED, EXP_NORMAL, DARK_INTENSE],

    [CHAR_DARKNESS, "DARKNESS", "\"Ya. Kalian berdua — yang pertama. Wrath dan Pride. Kalian adalah fondasinya.\"",
        EXP_SERIOUS, EXP_SERIOUS, DARK_INTENSE],

    // BAGIAN 2 — LIMA TARGET
    [CHAR_SERAN,    "SERAN", "\"Lima lagi. Siapa yang kamu inginkan?\"",
        EXP_SERIOUS, EXP_SERIOUS, DARK_PURPLE],

    [CHAR_NARASI,   "", "[ Lima nama. Lima luka yang berbeda. Lima celah yang bisa dimasuki kegelapan. ]",
        EXP_THINKING, EXP_THINKING, DARK_PURPLE],

    [CHAR_DARKNESS, "DARKNESS", "\"Temukan mereka. Bawa mereka masuk.\"",
        EXP_SERIOUS, EXP_SERIOUS, DARK_INTENSE],

    [CHAR_KAEL,     "KAEL", "\"Dengan paksa?\"",
        EXP_SERIOUS, EXP_NORMAL, DARK_DEFAULT],

    [CHAR_DARKNESS, "DARKNESS", "\"Tidak. Orang yang dipaksa mudah patah. Orang yang datang sendiri... jauh lebih berbahaya.\"",
        EXP_THINKING, EXP_SMIRK, DARK_PURPLE],

    [CHAR_SERAN,    "SERAN", "\"Aku mengerti. Kita masuk lewat luka mereka masing-masing.\"",
        EXP_NORMAL, EXP_SMIRK, DARK_DEFAULT],

    [CHAR_DARKNESS, "DARKNESS", "\"Tepat.\"",
        EXP_NORMAL, EXP_SMIRK, DARK_EXPAND],

    // BAGIAN 3 — JANJI KEPADA KAEL
    [CHAR_NARASI,   "", "[ Kael menatap tangannya sebentar. Lalu mengepalkan tinju. ]",
        EXP_SAD, EXP_THINKING, DARK_DEFAULT],

    [CHAR_KAEL,     "KAEL", "\"Keluargaku. Orang-orang yang membunuh mereka — kamu janji.\"",
        EXP_SAD, EXP_THINKING, DARK_DEFAULT],

    [CHAR_NARASI,   "", "[ Keheningan. Aura Darkness tidak langsung menjawab. Berputar pelan. ]",
        EXP_SAD, EXP_THINKING, DARK_PURPLE],

    [CHAR_DARKNESS, "DARKNESS", "\"Mereka yang membunuh keluargamu akan merasakan akibatnya. Aku janji.\"",
        EXP_SAD, EXP_THINKING, DARK_INTENSE],

    [CHAR_NARASI,   "", "[ Kael mengangguk. Satu kali. Tidak ada lagi kata-kata. Itu sudah cukup. ]",
        EXP_DETERMINED, EXP_THINKING, DARK_DEFAULT],

    [CHAR_NARASI,   "", "[ Seran menatap interaksi itu dari samping — tidak berkomentar. Tapi ada sesuatu di matanya yang sulit dibaca. ]",
        EXP_DETERMINED, EXP_SERIOUS, DARK_DEFAULT],

    // BAGIAN 4 — MISI DIMULAI
    [CHAR_NARASI,   "", "[ Aura Darkness perlahan turun kembali ke kedalaman. Hampir menghilang. ]",
        EXP_SERIOUS, EXP_SERIOUS, DARK_DEFAULT],

    [CHAR_DARKNESS, "DARKNESS", "\"Ingat — jangan berhenti sampai ketujuhnya terkumpul.\"",
        EXP_SERIOUS, EXP_SERIOUS, DARK_EXPAND],

    [CHAR_NARASI,   "", "[ Aura menghilang. Kegelapan kembali absolut. Hanya Seran dan Kael yang tersisa di tepi palung. ]",
        EXP_SERIOUS, EXP_SERIOUS, DARK_DEFAULT],

    [CHAR_KAEL,     "KAEL", "\"Kamu punya rencana?\"",
        EXP_SERIOUS, EXP_NORMAL, DARK_DEFAULT],

    [CHAR_SERAN,    "SERAN", "\"Selalu.\"",
        EXP_NORMAL, EXP_SMIRK, DARK_DEFAULT],

    [CHAR_NARASI,   "", "[ Di sinilah segalanya dimulai. Bukan di medan perang. Bukan di istana. Di tepi palung yang sunyi — dua orang membuat keputusan yang akan mengubah segalanya. ]",
        EXP_SERIOUS, EXP_SERIOUS, DARK_DEFAULT],
];

dialog_index   = 0;
dialog_count   = array_length(dialog_list);

// -----------------------------------------------
// TYPEWRITER
// -----------------------------------------------
full_text      = "";
displayed_text = "";
char_index     = 0;
type_timer     = 0;
type_delay     = 2;
text_done      = false;
current_char   = CHAR_NONE;
current_name   = "";

// -----------------------------------------------
// DIALOG BOX
// -----------------------------------------------
box_h         = 180;
box_y         = room_height - box_h - 20;
box_alpha     = 0.0;
box_padding   = 30;
name_box_h    = 36;

// -----------------------------------------------
// SCENE STATE
// -----------------------------------------------
STATE_INTRO   = 0;
STATE_DIALOG  = 1;
STATE_ENDING  = 2;
state         = STATE_INTRO;

intro_timer   = 0;
intro_duration = 90;

overlay_alpha = 1.0;
fade_out      = false;
input_cd      = 0;

// Darkness visibility — hilang setelah dialog index 23
darkness_gone = false;
// BGM Scene 2
audio_stop_all();
audio_play_sound(snd_bgm_scene2, 1, true);