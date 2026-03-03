// Outer blob
draw_set_alpha(alpha * 0.35);
draw_set_color(col);
draw_circle(x, y, size * 2.2, false);

// Mid layer
draw_set_alpha(alpha * 0.6);
draw_circle(x, y, size * 1.4, false);

// Core
draw_set_alpha(alpha);
draw_circle(x, y, size, false);

// Drip tail ke bawah
var _tail_len = size * 2.5;
var _steps = 6;
var _s;
for (_s = 1; _s <= _steps; _s++) {
    var _t      = _s / _steps;
    var _tail_r = size * (1 - _t * 0.8);
    var _tail_a = alpha * (1 - _t) * 0.5;
    draw_set_alpha(_tail_a);
    draw_circle(x, y + (_tail_len * _t), _tail_r, false);
}

// Blue inner glow
if (size > 4) {
    draw_set_alpha(alpha * 0.25);
    draw_set_color(make_color_rgb(0, 60, 120));
    draw_circle(x, y, size * 0.6, false);
}

draw_set_alpha(1);
draw_set_color(c_white);