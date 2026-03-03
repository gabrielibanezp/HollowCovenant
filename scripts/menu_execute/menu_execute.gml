function menu_execute(_index) {
    switch (_index) {
        case 0:
            audio_stop_all();
            room_goto(rm_scene2);
        break;
        case 1:
            show_message("Options — Coming Soon");
        break;
        case 2:
            show_message("Credits — Coming Soon");
        break;
        case 3:
            audio_stop_all();
            room_goto(rm_book);
        break;
        case 4:
            audio_stop_all();
            game_end();
        break;
    }
}