var _w = display_get_gui_width();
rc_ui_text(_w / 2, 40, "GMRevenueCat", RC_COL_ACCENT, fa_center);
rc_ui_text(_w / 2, 68, obj_rc_demo_app.version, RC_COL_DIM, fa_center);
rc_ui_text(_w / 2, 92, "Mode: " + rc_mode() + ".  Put your public SDK keys in the extension options (AndroidApiKey, iOSApiKey), then open Setup.", RC_COL_TEXT, fa_center);

var _y = 140;
for (var _i = 0; _i < array_length(pages); _i++)
{
    var _p = pages[_i];
    if (rc_ui_button(_w / 2 - 540, _y, 280, 52, string(_i + 1) + ".  " + _p[0])) room_goto(_p[1]);
    draw_set_colour(RC_COL_DIM);
    draw_text_ext(_w / 2 - 240, _y + 6, _p[2], 20, 780);
    _y += 66;
}
rc_ui_text(_w / 2, _y + 14, "Every page has 'Run all (checks)', which plays its scenario and checks what each call answers.", RC_COL_DIM, fa_center);
rc_ui_text(_w / 2, _y + 38, "Purchases are real store purchases: use sandbox / test accounts (see TESTING.md).", RC_COL_DIM, fa_center);
