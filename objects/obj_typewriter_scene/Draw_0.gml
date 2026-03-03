// Paksa gambar hitam dulu
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);

// Teks
if (overlay_alpha < 1) {
    draw_set_font(fnt_typewriter);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(200, 195, 180));
    draw_set_alpha(1);
    draw_text_ext(160, 160, displayed_text, -1, room_width - 320);

    // Cursor
    if (!text_done && cursor_visible) {
        var _cy = 160 + string_height_ext(displayed_text, -1, room_width - 320);
        draw_set_color(make_color_rgb(200, 195, 180));
        draw_rectangle(160, _cy, 170, _cy + 20, false);
    }
}

// Fade overlay
if (overlay_alpha > 0) {
    draw_set_alpha(overlay_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
}

draw_set_alpha(1);
draw_set_color(c_white);