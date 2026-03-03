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
overlay_alpha  = 1.0;
phase          = 0; // 0=fadein 1=typing 2=hold 3=done
depth          = -9999;

global.menu_reveal = false;
show_message("typewriter object EXISTS");