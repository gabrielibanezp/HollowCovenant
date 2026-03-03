var _w = display_get_gui_width();
var _h = display_get_gui_height();

if (clash_flash_alpha > 0.01) {
    draw_set_alpha(clash_flash_alpha);
    draw_set_color(clash_flash_color);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}

if (logo_alpha > 0.01 && sprite_exists(logo_sprite)) {
    draw_set_alpha(logo_alpha);
    draw_sprite_ext(
        logo_sprite,
        0,
        _w / 2,
        _h / 2,
        logo_scale,
        logo_scale,
        0,
        c_white,
        logo_alpha
    );
    draw_set_alpha(1);
}

if (overlay_alpha > 0.01) {
    draw_set_alpha(overlay_alpha);
    draw_set_color(overlay_color);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}