spd      = random_range(0.2, 0.9);
dir      = random_range(80, 100);
drift_x  = random_range(-0.3, 0.3);

alpha    = random_range(0.3, 0.85);
size     = random_range(2, 7);
col      = choose(
               make_color_rgb(0,  10,  30),
               make_color_rgb(0,  30,  60),
               make_color_rgb(10,  5,  25)
           );

max_life = random_range(180, 360);
life     = 0;

wobble_speed  = random_range(0.02, 0.06);
wobble_amp    = random_range(0.4, 1.2);
wobble_offset = random(pi * 2);

if (variable_instance_exists(id, "y_offset")) {
    y += y_offset;
}