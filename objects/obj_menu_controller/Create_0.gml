global.menu_reveal  = false;

panel_h             = room_height / 2;
top_panel_y         = -panel_h;
bot_panel_y         = room_height;
top_target          = 0;
bot_target          = panel_h;
panel_speed         = 0.12;
panels_landed       = false;

menu_items = ["Start", "Options", "Credits", "Book", "Exit Game"];
menu_selected       = 0;
menu_count          = array_length(menu_items);

menu_alpha          = 0.0;
menu_visible        = false;
item_spacing        = 70;
menu_start_y        = room_height / 2 - ((menu_count - 1) * item_spacing / 2);

input_cooldown      = 0;

STATE_HIDDEN        = 0;
STATE_ANIMATING     = 1;
STATE_MENU          = 2;
state               = STATE_HIDDEN;

deco_alpha          = 0.0;
// TYPEWRITER variables
var _full = "Phase 1 bukan tentang perang besar. Ini tentang awal dari sesuatu yang tak bisa dihentikan.\n\nBukan kehancuran kota. Bukan teriakan atau ledakan.\n\nHanya keputusan-keputusan kecil — yang perlahan, tanpa disadari, membuat kehancuran menjadi satu-satunya arah.\n\nDi kedalaman kota bawah laut Thalassoria, sesuatu yang telah lama tersegel mulai bergerak kembali.\n\nDan semuanya… bermula dari dua orang.";
full_text      = _full;
char_index     = 0;
displayed_text = "";
type_timer     = 0;
type_delay     = 3;
cursor_visible = true;
cursor_timer   = 0;
hold_timer     = 0;
hold_duration  = 180;
text_done      = false;
sound_cooldown = 0;
tw_phase       = 0;
tw_overlay     = 1.0;
// BGM Menu
audio_stop_all();
audio_play_sound(snd_bgm_menu, 1, true);