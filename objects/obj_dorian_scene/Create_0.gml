// -----------------------------------------------
// KARAKTER CONSTANTS
// -----------------------------------------------
CHAR_NONE    = 0;
CHAR_DORIAN  = 1;
CHAR_SERAN   = 2;
CHAR_PENAGIH = 3;
CHAR_NARASI  = 4;

// -----------------------------------------------
// POSISI KARAKTER
// -----------------------------------------------
dorian_x        = room_width * 0.30;
dorian_y        = room_height - 160;
seran_x         = room_width * 0.72;
seran_y         = room_height - 160;
penagih_x       = room_width * 0.55;
penagih_y       = room_height - 160;

// Start dari bawah layar
dorian_draw_y   = room_height + 20;
seran_draw_y    = room_height + 20;
penagih_draw_y  = room_height + 20;

// Alpha
dorian_alpha    = 0.0;
seran_alpha     = 0.0;
penagih_alpha   = 0.0;
DIM_ALPHA       = 0.3;
BRIGHT_ALPHA    = 1.0;

// Scale
dorian_scale    = 0.85;
seran_scale     = 0.85;
penagih_scale   = 0.9;

// Sprite aktif
dorian_sprite   = spr_dorian_neutral;
seran_sprite  = spr_seran_normal;

// -----------------------------------------------
// DIALOG LIST
// Format: [CHAR_ID, "Nama", "Teks", DORIAN_SPR, SERAN_SPR, PENAGIH_VISIBLE]
// PENAGIH_VISIBLE: true/false
// -----------------------------------------------
dialog_list = [
    // INTRO NARASI
    [CHAR_NARASI,  "",         "[ Toko Dorian Crest. Rak setengah kosong. Kertas tagihan tersembunyi di balik meja. Seran masuk sebagai pelanggan biasa — membeli sesuatu kecil, tidak mencolok. ]",
        spr_dorian_serious, spr_seran_normal, false],

    [CHAR_NARASI,  "",         "[ Saat Seran membayar, seorang penagih masuk. Dorian langsung pucat. ]",
        spr_dorian_shocked, spr_seran_normal, true],

    // DIALOG PENAGIH & DORIAN
    [CHAR_PENAGIH, "PENAGIH",  "\"Dorian. Minggu ini batas akhir pembayaran ke Dewan Pajak. Kalau tidak lunas—\"",
        spr_dorian_shocked, spr_seran_normal, true],

    [CHAR_DORIAN,  "DORIAN",   "\"Aku tahu, aku tahu. Aku sedang mengusahakan—\"",
        spr_dorian_serious, spr_seran_normal, true],

    [CHAR_PENAGIH, "PENAGIH",  "\"Usaha kamu sudah tiga bulan. Dewan tidak punya waktu untuk usaha.\"",
        spr_dorian_serious, spr_seran_normal, true],

    // PENAGIH PERGI
    [CHAR_NARASI,  "",         "[ Penagih pergi. Dorian mencoba terlihat normal untuk pelanggan yang tersisa — termasuk Seran. ]",
        spr_dorian_neutral, spr_seran_normal, false],

    // SERAN KELUAR
    [CHAR_SERAN,   "SERAN",    "\"Terima kasih.\"",
        spr_dorian_neutral, spr_seran_smile, false],

    // NARASI SERAN KELUAR
    [CHAR_NARASI,  "",         "[ Seran keluar. Di luar toko, langkahnya melambat sebentar. Mencatat. ]",
        spr_dorian_neutral, spr_seran_serious, false],

    // SERAN BERBISIK
    [CHAR_SERAN,   "SERAN",    "\"Orang yang takut kehilangan segalanya... akan menerima apapun yang ditawarkan.\"",
        spr_dorian_neutral, spr_seran_smirk, false],

    // NARASI PENUTUP
    [CHAR_NARASI,  "",         "[ Di sinilah celahnya. Bukan keserakahan — tapi ketakutan kehilangan. Dorian Crest bukan pencuri. Dia hanya seseorang yang hampir tenggelam. ]",
        spr_dorian_neutral, spr_seran_serious, false],
];

dialog_index  = 0;
dialog_count  = array_length(dialog_list);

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
box_h        = 160;
box_y        = room_height - box_h - 20;
box_alpha    = 0.0;
box_padding  = 30;
name_box_h   = 36;

// Penagih visible tracker
penagih_visible = false;

// -----------------------------------------------
// SCENE STATE
// -----------------------------------------------
STATE_FADEIN  = 0;
STATE_DIALOG  = 1;
STATE_FADEOUT = 2;

state         = STATE_FADEIN;
intro_timer   = 0;
intro_done    = false;

overlay_alpha = 1.0;
fade_out      = false;
input_cd      = 0;

// Load dialog pertama
// (akan diload setelah fade in selesai)

// BGM Scene Dorian
audio_stop_all();
audio_play_sound(snd_bgm_dorian, 1, true);