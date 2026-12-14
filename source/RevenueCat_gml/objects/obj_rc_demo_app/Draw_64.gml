// Footer: version, mode, user, results so far
var _w = display_get_gui_width(), _h = display_get_gui_height();
draw_set_colour(c_black);
draw_set_alpha(0.6);
draw_rectangle(0, _h - 30, _w, _h, false);
draw_set_alpha(1);
var _mode = rc_mode();
var _user = (_mode == "live") ? "   |   user " + revenuecat_get_app_user_id() : "";
rc_ui_text(12, _h - 25, version + "   |   " + _mode + _user, RC_COL_DIM);
if (global.rc_pass + global.rc_fail > 0)
    rc_ui_text(_w - 12, _h - 25, $"checks: {global.rc_pass} passed, {global.rc_fail} failed", global.rc_fail ? RC_COL_BAD : RC_COL_OK, fa_right);
