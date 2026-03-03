var _w  = room_width;
var _h  = room_height;
var _cx = _w / 2;

// -----------------------------------------------
// BACKGROUND — foto toko full layar
// -----------------------------------------------
draw_sprite_stretched(spr_bg_dorian, 0, 0, 0, room_width, room_height);

// Overlay gelap tipis biar karakter kontras
draw_set_alpha(0.35);
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);

// Vignette pojok
draw_set_alpha(0.4);
draw_set_color(c_black);
draw_rectangle(0, 0, 120, _h, false);
draw_rectangle(_w - 120, 0, _w, _h, false);
draw_rectangle(0, 0, _w, 80, false);

// -----------------------------------------------
// PENAGIH — silhouette gelap di tengah
// -----------------------------------------------
if (penagih_alpha > 0.01) {
    var _px = penagih_x;
    var _py = penagih_draw_y;
    var _pa = penagih_alpha;

    draw_set_alpha(_pa * 0.9);
    draw_set_color(make_color_rgb(15, 12, 20));
    draw_ellipse(_px - 30, _py - 320, _px + 30, _py - 240, false);
    draw_rectangle(_px - 40, _py - 240, _px + 40, _py - 80, false);
    draw_rectangle(_px - 38, _py - 80, _px - 10, _py, false);
    draw_rectangle(_px + 10, _py - 80, _px + 38, _py, false);
    draw_rectangle(_px - 65, _py - 230, _px - 40, _py - 120, false);
    draw_rectangle(_px + 40, _py - 230, _px + 65, _py - 120, false);

    draw_set_alpha(_pa * 0.12);
    draw_set_color(make_color_rgb(30, 20, 50));
    draw_ellipse(_px - 70, _py - 340, _px + 70, _py, false);
}

// -----------------------------------------------
// DORIAN — kiri
// -----------------------------------------------
if (dorian_alpha > 0.01 && sprite_exists(dorian_sprite)) {
    draw_sprite_ext(
        dorian_sprite, 0,
        dorian_x, dorian_draw_y,
        dorian_scale, dorian_scale,
        0, c_white, dorian_alpha
    );
}

// -----------------------------------------------
// SERAN — kanan (flip)
// -----------------------------------------------
if (seran_alpha > 0.01 && sprite_exists(seran_sprite)) {
    draw_sprite_ext(
        seran_sprite, 0,
        seran_x, seran_draw_y,
        -seran_scale, seran_scale,
        0, c_white, seran_alpha
    );
}

// -----------------------------------------------
// DIALOG BOX
// -----------------------------------------------
if (box_alpha > 0.01 && state == STATE_DIALOG) {

    var _bx = 20;
    var _by = room_height - box_h - 20;
    var _bw = _w - 40;
    var _bh = box_h;

    // Box background
    draw_set_alpha(box_alpha * 0.92);
    draw_set_color(make_color_rgb(5, 8, 18));
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);

    // Border
    draw_set_alpha(box_alpha * 0.7);
    draw_set_color(make_color_rgb(50, 80, 130));
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);

    // Accent line atas
    draw_set_alpha(box_alpha * 0.9);
    draw_set_color(make_color_rgb(70, 120, 180));
    draw_rectangle(_bx, _by, _bx + _bw, _by + 2, false);

    // Portrait square
    var _port_size = _bh - 16;
    var _port_x    = _bx + 8;
    var _port_y    = _by + 8;

    // Warna per karakter
    var _port_col;
    switch (current_char) {
        case CHAR_DORIAN:  _port_col = make_color_rgb(200, 170, 40);  break;
        case CHAR_SERAN:   _port_col = make_color_rgb(40,  80,  180); break;
        case CHAR_PENAGIH: _port_col = make_color_rgb(60,  50,  80);  break;
        default:           _port_col = make_color_rgb(60,  60,  80);
    }

    // Background portrait
    draw_set_alpha(box_alpha);
    draw_set_color(make_color_rgb(15, 18, 30));
    draw_rectangle(_port_x, _port_y, _port_x + _port_size, _port_y + _port_size, false);

    // Border portrait
    draw_set_alpha(box_alpha);
    draw_set_color(_port_col);
    draw_rectangle(_port_x, _port_y, _port_x + _port_size, _port_y + _port_size, true);

    // Gambar portrait
    var _pspr = -1;
    if (current_char == CHAR_DORIAN)  _pspr = dorian_sprite;
    if (current_char == CHAR_SERAN)   _pspr = seran_sprite;

    if (_pspr != -1 && sprite_exists(_pspr)) {
        var _sw     = sprite_get_width(_pspr);
        var _sh     = sprite_get_height(_pspr);
        var _sscale = min(_port_size / _sw, _port_size / _sh) * 0.95;
        draw_set_alpha(box_alpha);
        draw_sprite_ext(_pspr, 0,
            _port_x + _port_size / 2,
            _port_y + _port_size,
            _sscale, _sscale, 0, c_white, box_alpha);
    }

    // Penagih portrait — silhouette mini
    if (current_char == CHAR_PENAGIH) {
        var _mx = _port_x + _port_size / 2;
        var _my = _port_y + _port_size - 10;
        draw_set_alpha(box_alpha * 0.85);
        draw_set_color(make_color_rgb(20, 15, 30));
        draw_ellipse(_mx - 16, _my - 80, _mx + 16, _my - 48, false);
        draw_rectangle(_mx - 20, _my - 48, _mx + 20, _my - 10, false);
        draw_rectangle(_mx - 18, _my - 10, _mx - 5, _my, false);
        draw_rectangle(_mx + 5,  _my - 10, _mx + 18, _my, false);
    }

    // Narasi icon
    if (current_char == CHAR_NARASI) {
        draw_set_font(fnt_typewriter);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(box_alpha * 0.4);
        draw_set_color(make_color_rgb(100, 100, 120));
        draw_text(_port_x + _port_size/2, _port_y + _port_size/2, "[ ]");
    }

    // Nama + teks
    var _tx = _port_x + _port_size + 16;
    var _tw = _bw - _port_size - 32;

    if (current_char != CHAR_NARASI && current_name != "") {
        draw_set_font(fnt_vn_name);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_alpha(box_alpha);
        draw_set_color(_port_col);
        draw_text(_tx, _by + 12, current_name);

        var _nw = string_width(current_name);
        draw_set_alpha(box_alpha * 0.5);
        draw_rectangle(_tx, _by + 34, _tx + _nw, _by + 36, false);
    }

    draw_set_font(fnt_typewriter);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_alpha(box_alpha);
    draw_set_color(current_char == CHAR_NARASI
        ? make_color_rgb(160, 155, 140)
        : make_color_rgb(220, 215, 200));
    var _text_y = (current_char == CHAR_NARASI) ? _by + 20 : _by + 42;
    draw_text_ext(_tx, _text_y, displayed_text, -1, _tw);

    // Continue ▼
    if (text_done) {
        var _blink = (current_time mod 800) < 400;
        if (_blink) {
            draw_set_halign(fa_right);
            draw_set_alpha(box_alpha * 0.7);
            draw_set_color(make_color_rgb(150, 180, 220));
            draw_text(_bx + _bw - 16, _by + _bh - 24, "▼");
        }
    }
}

// -----------------------------------------------
// FADE OVERLAY
// -----------------------------------------------
if (overlay_alpha > 0.01) {
    draw_set_alpha(overlay_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);