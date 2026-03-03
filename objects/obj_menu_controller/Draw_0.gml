var _w = room_width;
var _h = room_height;

// TYPEWRITER draw
if (tw_phase < 3) {
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);

    if (tw_overlay < 1) {
        draw_set_font(fnt_typewriter);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(200, 195, 180));
        draw_set_alpha(1);
        draw_text_ext(160, 160, displayed_text, -1, _w - 320);

        if (!text_done && cursor_visible) {
            var _cy = 160 + string_height_ext(displayed_text, -1, _w - 320);
            draw_set_color(make_color_rgb(200, 195, 180));
            draw_rectangle(160, _cy, 170, _cy + 20, false);
        }
    }

    if (tw_overlay > 0) {
        draw_set_alpha(tw_overlay);
        draw_set_color(c_black);
        draw_rectangle(0, 0, _w, _h, false);
    }

    draw_set_alpha(1);
    draw_set_color(c_white);
    exit;
}

var _cx = _w / 2;

// -----------------------------------------------
// BACKGROUND FOTO
// -----------------------------------------------
draw_sprite_stretched(spr_bg_menu, 0, 0, 0, _w, _h);

// Overlay gelap biar teks kontras
draw_set_alpha(0.15);
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);

// Vignette kiri kanan
var _vig_size = 300;
draw_set_alpha(0.5);
draw_set_color(c_black);
draw_rectangle(0, 0, _vig_size, _h, false);
draw_rectangle(_w - _vig_size, 0, _w, _h, false);

// Top panel
draw_set_alpha(0.92);
draw_set_color(make_color_rgb(6, 10, 18));
draw_rectangle(0, top_panel_y, _w, top_panel_y + panel_h, false);

// Bottom panel
draw_set_alpha(0.92);
draw_set_color(make_color_rgb(6, 10, 18));
draw_rectangle(0, bot_panel_y, _w, bot_panel_y + panel_h, false);

// Garis divider tipis tengah
draw_set_alpha(deco_alpha * 0.5);
draw_set_color(make_color_rgb(40, 90, 130));
draw_rectangle(_cx - 180, _h/2 - 1, _cx + 180, _h/2 + 1, false);

if (panels_landed) {

    // Garis flanking kiri kanan judul
    draw_set_color(make_color_rgb(50, 100, 140));
    draw_set_alpha(deco_alpha * menu_alpha * 0.7);
    draw_rectangle(80, _h * 0.18 - 1, _cx - 220, _h * 0.18, false);
    draw_rectangle(_cx + 220, _h * 0.18 - 1, _w - 80, _h * 0.18, false);

    // Judul
    draw_set_font(fnt_menu_title);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(menu_alpha);
    draw_set_color(make_color_rgb(220, 210, 185));
    draw_text(_cx, _h * 0.18, "HOLLOW COVENANT");

    // Tagline
    draw_set_font(fnt_typewriter);
    draw_set_alpha(menu_alpha * 0.55);
    draw_set_color(make_color_rgb(100, 150, 180));
    draw_text(_cx, _h * 0.18 + 48, "— From the depths, something stirs —");

    // Garis bawah judul
    draw_set_alpha(deco_alpha * menu_alpha * 0.6);
    draw_set_color(make_color_rgb(50, 110, 160));
    draw_rectangle(_cx - 260, _h * 0.18 + 68, _cx + 260, _h * 0.18 + 70, false);

    // Menu items
    draw_set_font(fnt_menu_item);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    var _menu_center_y = _h * 0.54;
    var _i;
    for (_i = 0; _i < menu_count; _i++) {
        var _iy     = _menu_center_y + (_i - (menu_count - 1) / 2) * item_spacing;
        var _is_sel = (_i == menu_selected);

        if (_is_sel) {
            draw_set_alpha(menu_alpha * 0.12);
            draw_set_color(make_color_rgb(60, 140, 200));
            draw_rectangle(_cx - 200, _iy - 22, _cx + 200, _iy + 22, false);

            draw_set_alpha(menu_alpha * 0.9);
            draw_set_color(make_color_rgb(80, 170, 220));
            draw_rectangle(_cx - 200, _iy - 1, _cx - 165, _iy + 1, false);
            draw_rectangle(_cx + 165, _iy - 1, _cx + 200, _iy + 1, false);

            draw_set_alpha(menu_alpha);
            draw_set_color(make_color_rgb(255, 245, 210));
            draw_text(_cx, _iy, menu_items[_i]);
        } else {
            draw_set_alpha(menu_alpha * 0.38);
            draw_set_color(make_color_rgb(120, 118, 110));
            draw_text(_cx, _iy, menu_items[_i]);
        }
    }

    // Bottom info
    draw_set_font(fnt_typewriter);
    draw_set_halign(fa_left);
    draw_set_valign(fa_bottom);
    draw_set_alpha(menu_alpha * 0.25);
    draw_set_color(make_color_rgb(80, 80, 80));
    draw_text(60, _h - 40, "THALASSORIA  //  PHASE I");

    draw_set_halign(fa_right);
    draw_text(_w - 60, _h - 40, "v0.1.0  BUILD 2026");

    draw_set_alpha(deco_alpha * menu_alpha * 0.2);
    draw_set_color(make_color_rgb(60, 60, 60));
    draw_rectangle(60, _h - 55, _w - 60, _h - 54, false);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(menu_alpha * 0.30);
    draw_set_color(make_color_rgb(100, 100, 100));
    draw_text(_cx, _h - 40, "↑ ↓  Navigate     ENTER  Confirm");
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);