life++;

x += sin(wobble_offset + life * wobble_speed) * wobble_amp + drift_x;
x += lengthdir_x(spd, dir);
y += lengthdir_y(spd, dir);

spd = lerp(spd, 0.1, 0.01);

var _life_ratio = life / max_life;
if (_life_ratio > 0.7) {
    alpha = lerp(alpha, 0, 0.03);
}

if (life >= max_life || y > room_height + 20 || alpha < 0.02) {
    instance_destroy();
}