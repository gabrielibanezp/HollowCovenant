var _w  = room_width;
var _h  = room_height;
var _cx = _w / 2;
var _cy = _h / 2;

// Background
draw_set_alpha(1);
draw_set_color(make_color_rgb(5, 5, 10));
draw_rectangle(0, 0, _w, _h, false);

// Vignette
draw_set_alpha(0.5);
draw_set_color(c_black);
draw_rectangle(0, 0, 200, _h, false);
draw_rectangle(_w - 200, 0, _w, _h, false);
draw_rectangle(0, 0, _w, 150, false);
draw_rectangle(0, _h - 150, _w, _h, false);

// -----------------------------------------------
// BUKU
// -----------------------------------------------
var _by = _cy + float_offset;

if (book_alpha > 0.01) {
    var _book_spr;
    switch (state) {
        case STATE_FADEIN:
        case STATE_CLOSED:
            _book_spr = spr_notebook_no_open;
        break;
        case STATE_OPENING:
            _book_spr = (open_timer < open_duration / 2)
                ? spr_notebook_tutup
                : spr_notebook_open;
        break;
        case STATE_OPEN:
            _book_spr = spr_notebook_open;
        break;
        case STATE_CLOSING:
            _book_spr = spr_notebook_tutup;
        break;
        default:
            _book_spr = spr_notebook_no_open;
    }

    if (sprite_exists(_book_spr)) {
        draw_set_alpha(book_alpha);
        draw_sprite_ext(
            _book_spr, 0,
            _cx, _by,
            book_scale, book_scale,
            0, c_white, book_alpha
        );
    }
}

// Hint SPACE saat buku tertutup
if (state == STATE_CLOSED) {
    draw_set_font(fnt_typewriter);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    var _blink = (current_time mod 900) < 500;
    draw_set_alpha(_blink ? 0.6 : 0.2);
    draw_set_color(make_color_rgb(180, 170, 150));
    draw_text(_cx, _cy + 260, "SPACE — Open");
}

// -----------------------------------------------
// NAMA-NAMA TARGET
// -----------------------------------------------
if (state == STATE_OPEN && names_alpha > 0.01) {

    var _list_x = _cx - 160;
    var _list_y = _cy - 95;
    var _spacing = 42;

    var _i;
    for (_i = 0; _i < target_count; _i++) {
        var _is_sel = (selected_row == _i);
        var _col    = sin_colors[_i];
        var _iy     = _list_y + _i * _spacing;

        if (_is_sel) {
            // Highlight bar
            draw_set_alpha(names_alpha * 0.18);
            draw_set_color(_col);
            draw_rectangle(_list_x - 20, _iy - 14, _list_x + 340, _iy + 16, false);

            // Teks terang
            draw_set_font(fnt_vn_name);
            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);
            draw_set_alpha(names_alpha);
            draw_set_color(_col);
            draw_text(_list_x, _iy, "> " + target_names[_i]);

            // Glow line bawah
            draw_set_alpha(names_alpha * 0.4);
            draw_rectangle(_list_x, _iy + 16, _list_x + 300, _iy + 17, false);
        } else {
            draw_set_font(fnt_vn_name);
            draw_set_halign(fa_left);
            draw_set_valign(fa_middle);
            draw_set_alpha(names_alpha * 0.35);
            draw_set_color(make_color_rgb(160, 155, 140));
            draw_text(_list_x, _iy, target_names[_i]);
        }
    }

    // BACK TO MENU
    var _back_y   = _list_y + target_count * _spacing + 20;
    var _back_sel = (selected_row == target_count);

    if (_back_sel) {
        draw_set_alpha(names_alpha * 0.18);
        draw_set_color(make_color_rgb(100, 100, 100));
        draw_rectangle(_list_x - 20, _back_y - 14, _list_x + 220, _back_y + 16, false);

        draw_set_font(fnt_vn_name);
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        draw_set_alpha(names_alpha);
        draw_set_color(make_color_rgb(180, 180, 180));
        draw_text(_list_x, _back_y, "> Back to Menu");
    } else {
        draw_set_font(fnt_vn_name);
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        draw_set_alpha(names_alpha * 0.3);
        draw_set_color(make_color_rgb(120, 120, 120));
        draw_text(_list_x, _back_y, "Back to Menu");
    }

    // Navigate hint
    draw_set_font(fnt_typewriter);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(names_alpha * 0.3);
    draw_set_color(make_color_rgb(100, 100, 100));
    draw_text(_cx, _h - 40, "↑ ↓  Navigate     ENTER  Select");
}

// Fade overlay
if (overlay_alpha > 0.01) {
    draw_set_alpha(overlay_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);