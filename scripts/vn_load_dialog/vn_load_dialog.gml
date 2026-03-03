function vn_load_dialog(_index) {
    var _data = dialog_list[_index];

    current_char   = _data[0];
    current_name   = _data[1];
    full_text      = _data[2];
    var _kexp      = _data[3];
    var _sexp      = _data[4];
    dark_frame     = _data[5];

    displayed_text = "";
    char_index     = 0;
    type_timer     = 0;
    text_done      = false;

    // Update sprite Kael
    switch (_kexp) {
        case EXP_NORMAL:     kael_sprite = spr_kael_normal;     break;
        case EXP_TALKING:    kael_sprite = spr_kael_talking;    break;
        case EXP_ANGRY:      kael_sprite = spr_kael_angry;      break;
        case EXP_SERIOUS:    kael_sprite = spr_kael_serious;    break;
        case EXP_THINKING:   kael_sprite = spr_kael_thinking;   break;
        case EXP_SHOCKED:    kael_sprite = spr_kael_shocked;    break;
        case EXP_SAD:        kael_sprite = spr_kael_sad;        break;
        case EXP_DETERMINED: kael_sprite = spr_kael_determined; break;
        default:             kael_sprite = spr_kael_normal;
    }

    // Update sprite Seran
    switch (_sexp) {
        case EXP_NORMAL:   seran_sprite = spr_seran_normal;   break;
        case EXP_TALKING:  seran_sprite = spr_seran_talking;  break;
        case EXP_ANGRY:    seran_sprite = spr_seran_angry;    break;
        case EXP_SERIOUS:  seran_sprite = spr_seran_serious;  break;
        case EXP_THINKING: seran_sprite = spr_seran_thinking; break;
        case EXP_SHOCKED:  seran_sprite = spr_seran_shocked;  break;
        case EXP_SAD:      seran_sprite = spr_seran_sad;      break;
        case EXP_SMIRK:    seran_sprite = spr_seran_smirk;    break;
        default:           seran_sprite = spr_seran_normal;
    }
}