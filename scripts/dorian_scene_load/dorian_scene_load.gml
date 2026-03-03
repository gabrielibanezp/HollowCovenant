function dorian_scene_load(_index) {
    var _data = dialog_list[_index];

    current_char    = _data[0];
    current_name    = _data[1];
    full_text       = _data[2];
    dorian_sprite   = _data[3];
    seran_sprite    = _data[4];
    penagih_visible = _data[5];

    displayed_text  = "";
    char_index      = 0;
    type_timer      = 0;
    text_done       = false;
}