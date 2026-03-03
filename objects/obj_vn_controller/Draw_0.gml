var _w  = room_width;
var _h  = room_height;
var _cx = _w / 2;

// -----------------------------------------------
// BACKGROUND HITAM + SUBTLE GLOW BAWAH
// -----------------------------------------------
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);

// Subtle blue glow di bawah (palung effect)
draw_set_alpha(0.12);
draw_set_color(make_color_rgb(10, 20, 60));
draw_rectangle(0, _h * 0.55, _w, _h, false);

// -----------------------------------------------
// HITUNG TARGET ALPHA PER KARAKTER
// yang bicara = terang, yang diam = gelap 0.3
// -----------------------------------------------
var _ka_target = (current_char == CHAR_KAEL     || current_char == CHAR_NARASI) ? 1.0 : 0.3;
var _sa_target = (current_char == CHAR_SERAN    || current_char == CHAR_NARASI) ? 1.0 : 0.3;
var _da_target = (current_char == CHAR_DARKNESS || current_char == CHAR_NARASI) ? 1.0 : 0.3;

kael_alpha  = lerp(kael_alpha,  _ka_target, 0.08);
seran_alpha = lerp(seran_alpha, _sa_target, 0.08);
if (!darkness_gone) {
    dark_alpha = lerp(dark_alpha, _da_target, 0.06);
} else {
    dark_alpha = max(0, dark_alpha - 0.02);
}

// -----------------------------------------------
// DARKNESS — tengah atas
// -----------------------------------------------
if (dark_alpha > 0.01) {
    var _dpulse = dark_scale + sin(dark_pulse) * 0.03;
    var _dspr   = vn_get_darkness_sprite(dark_frame);

    if (sprite_exists(_dspr)) {
        // Outer aura
        draw_set_alpha(dark_alpha * 0.12 * (0.8 + sin(dark_pulse) * 0.2));
        draw_set_color(make_color_rgb(60, 20, 120));
        draw_circle(dark_x, dark_y, 100, false);
        draw_set_alpha(dark_alpha * 0.07);
        draw_circle(dark_x, dark_y, 150, false);

        // Sprite
        draw_sprite_ext(
            _dspr, 0,
            dark_x, dark_y,
            _dpulse, _dpulse,
            0,
            make_color_rgb(180, 150, 255),
            dark_alpha
        );
    }
}

// -----------------------------------------------
// KAEL — kiri, di atas dialog box
// -----------------------------------------------
if (kael_alpha > 0.01 && sprite_exists(kael_sprite)) {
    draw_sprite_ext(
        kael_sprite, 0,
        kael_x, kael_y,
        kael_scale, kael_scale,
        0, c_white, kael_alpha
    );
}

// -----------------------------------------------
// SERAN — kanan, di atas dialog box (flip)
// -----------------------------------------------
if (seran_alpha > 0.01 && sprite_exists(seran_sprite)) {
    draw_sprite_ext(
        seran_sprite, 0,
        seran_x, seran_y,
        -seran_scale, seran_scale,
        0, c_white, seran_alpha
    );
}

// -----------------------------------------------
// DIALOG BOX — DOOM HUD STYLE
// -----------------------------------------------
if (box_alpha > 0.01 && state == STATE_DIALOG) {

    var _bx  = 20;
    var _by  = room_height - 160;
    var _bw  = room_width - 40;
    var _bh  = 140;

    // Box background utama
    draw_set_alpha(box_alpha * 0.92);
    draw_set_color(make_color_rgb(5, 8, 18));
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);

    // Border luar
    draw_set_alpha(box_alpha * 0.7);
    draw_set_color(make_color_rgb(50, 80, 130));
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);

    // Accent line atas
    draw_set_alpha(box_alpha * 0.9);
    draw_set_color(make_color_rgb(70, 120, 180));
    draw_rectangle(_bx, _by, _bx + _bw, _by + 2, false);

    // -----------------------------------------------
    // PORTRAIT SQUARE
    // -----------------------------------------------
    var _port_size = _bh - 16;
    var _port_x    = _bx + 8;
    var _port_y    = _by + 8;

    // Warna per karakter
    var _port_col;
    switch (current_char) {
        case CHAR_DARKNESS: _port_col = make_color_rgb(120, 60, 200); break;
        case CHAR_KAEL:     _port_col = make_color_rgb(180, 40, 40);  break;
        case CHAR_SERAN:    _port_col = make_color_rgb(40, 80, 180);  break;
        default:            _port_col = make_color_rgb(60, 60, 80);
    }

    // Background kotak portrait
    draw_set_alpha(box_alpha);
    draw_set_color(make_color_rgb(15, 18, 30));
    draw_rectangle(_port_x, _port_y, _port_x + _port_size, _port_y + _port_size, false);

    // Border portrait — static, tidak pulse
    draw_set_alpha(box_alpha);
    draw_set_color(_port_col);
    draw_rectangle(_port_x, _port_y, _port_x + _port_size, _port_y + _port_size, true);

    // Sprite portrait
    var _pspr = -1;
    if (current_char == CHAR_KAEL)     _pspr = kael_sprite;
    if (current_char == CHAR_SERAN)    _pspr = seran_sprite;
    if (current_char == CHAR_DARKNESS) _pspr = vn_get_darkness_sprite(dark_frame);

    if (_pspr != -1 && sprite_exists(_pspr)) {
        var _sw     = sprite_get_width(_pspr);
        var _sh     = sprite_get_height(_pspr);
        var _sscale = min(_port_size / _sw, _port_size / _sh) * 0.95;
        var _sx     = _port_x + _port_size / 2;
        var _sy     = _port_y + _port_size;
        draw_set_alpha(box_alpha);
        draw_sprite_ext(_pspr, 0, _sx, _sy, _sscale, _sscale, 0, c_white, box_alpha);
    }

    // Narasi — icon teks
    if (current_char == CHAR_NARASI) {
        draw_set_font(fnt_typewriter);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(box_alpha * 0.5);
        draw_set_color(make_color_rgb(100, 100, 120));
        draw_text(_port_x + _port_size / 2, _port_y + _port_size / 2, "[ ]");
    }

    // -----------------------------------------------
    // NAMA + TEKS — kanan portrait
    // -----------------------------------------------
    var _tx = _port_x + _port_size + 16;
    var _tw = _bw - _port_size - 32;

    // Nama
    if (current_char != CHAR_NARASI && current_name != "") {
        draw_set_font(fnt_vn_name);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_alpha(box_alpha);
        draw_set_color(_port_col);
        draw_text(_tx, _by + 12, current_name);

        // Garis bawah nama
        var _nw = string_width(current_name);
        draw_set_alpha(box_alpha * 0.5);
        draw_set_color(_port_col);
        draw_rectangle(_tx, _by + 34, _tx + _nw, _by + 36, false);
    }

    // Dialog text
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