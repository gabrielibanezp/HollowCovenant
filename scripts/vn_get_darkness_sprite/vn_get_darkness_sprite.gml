function vn_get_darkness_sprite(_frame) {
    switch (_frame) {
        case 1: return spr_darkness_1;
        case 2: return spr_darkness_2;
        case 3: return spr_darkness_3;
        case 4: return spr_darkness_4;
        default: return spr_darkness_1;
    }
}