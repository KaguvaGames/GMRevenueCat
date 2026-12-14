// RevenueCat demo: a small immediate-mode UI (Draw GUI only), the call tracker, PASS/FAIL checks and the step runner
// that the autotest uses.
//
// Keys: put your RevenueCat public SDK keys in the extension options (GMRevenueCat > AndroidApiKey / iOSApiKey).
// Without a key, and on desktop, every page still runs: it shows (and the autotest checks) the errors each call gives.

#macro RC_COL_PANEL   make_colour_rgb(34, 38, 52)
#macro RC_COL_BTN     make_colour_rgb(52, 58, 78)
#macro RC_COL_BTN_HOT make_colour_rgb(72, 82, 110)
#macro RC_COL_ACCENT  make_colour_rgb(242, 84, 91)
#macro RC_COL_TEXT    make_colour_rgb(232, 234, 240)
#macro RC_COL_DIM     make_colour_rgb(140, 146, 164)
#macro RC_COL_OK      make_colour_rgb(90, 210, 120)
#macro RC_COL_BAD     make_colour_rgb(255, 96, 86)

#macro RC_LOG_FILE    "gmrevenuecat_autotest_log.txt"

// ---------------------------------------------------------------------------------------------------------------------
// Modes: what the calls should answer here
// ---------------------------------------------------------------------------------------------------------------------

/// "stub" (desktop: every call NotSupported), "unconfigured" (phone, no key yet) or "live" (RevenueCat configured)
function rc_mode()
{
    if (!revenuecat_is_supported()) return "stub";
    return revenuecat_is_configured() ? "live" : "unconfigured";
}

/// The status a call that needs RevenueCat returns in this mode
function rc_expected()
{
    switch (rc_mode())
    {
        case "stub": return RevenueCatStatus.NotSupported;
        case "unconfigured": return RevenueCatStatus.NotConfigured;
    }
    return RevenueCatStatus.Ok;
}

// ---------------------------------------------------------------------------------------------------------------------
// Log and checks
// ---------------------------------------------------------------------------------------------------------------------

/// Appends a line to the page's log (shown on screen) and, in the autotest, to <save folder>/gmrevenuecat_autotest_log.txt
function rc_log(_line, _col = RC_COL_TEXT)
{
    array_push(global.rc_page_log, { text: _line, col: _col });
    if (array_length(global.rc_page_log) > 24) array_delete(global.rc_page_log, 0, 1);
    show_debug_message("[RevenueCat demo] " + _line);
    if (global.rc_autotest)
    {
        var _f = file_text_open_append(game_save_id + RC_LOG_FILE);
        file_text_write_string(_f, _line);
        file_text_writeln(_f);
        file_text_close(_f);
    }
}

/// A check: logs PASS / FAIL and counts it. Returns the condition.
function rc_check(_name, _cond, _detail = "")
{
    _cond = bool(_cond);
    if (_cond) global.rc_pass++; else global.rc_fail++;
    rc_log((_cond ? "PASS " : "FAIL ") + room_get_name(room) + ": " + _name + (_detail != "" ? "  (" + _detail + ")" : ""),
        _cond ? RC_COL_OK : RC_COL_BAD);
    return _cond;
}

/// One line for a result struct: status, error code and message
function rc_result_text(_r)
{
    if (!is_struct(_r)) return "no result";
    if (_r.success) return "OK";
    var _t = revenuecat_status_name(_r.status);
    if (_r.error_code != RevenueCatErrorCode.None) _t += " / " + revenuecat_error_name(_r.error_code);
    return _t + ": " + _r.error_message;
}

// ---------------------------------------------------------------------------------------------------------------------
// Call tracker: rc_call("name", function(cb) { return revenuecat_xxx(..., cb); }) runs an async call, keeps its sync
// status, how many times its callback ran (must be exactly once) and its result.
// ---------------------------------------------------------------------------------------------------------------------

function rc_call(_key, _start)
{
    var _entry = { status: undefined, count: 0, result: undefined };
    global.rc_calls[$ _key] = _entry;
    var _cb = method({ entry: _entry, key: _key }, function(_r)
    {
        entry.count++;
        entry.result = _r;
        rc_log($"  {key} -> {rc_result_text(_r)}", (is_struct(_r) && _r.success) ? RC_COL_OK : RC_COL_DIM);
        if (is_struct(_r) && variable_struct_exists(_r, "customer_info") && is_struct(_r.customer_info)) global.rc_customer_info = _r.customer_info;
    });
    _entry.status = _start(_cb);
    rc_log($"{_key}: returned {revenuecat_status_name(_entry.status)}");
    return _entry.status;
}

function rc_call_done(_key)
{
    var _e = global.rc_calls[$ _key];
    return is_struct(_e) && _e.count > 0;
}

function rc_call_result(_key)
{
    var _e = global.rc_calls[$ _key];
    return is_struct(_e) ? _e.result : undefined;
}

/// Checks a finished call: sync status, one callback, result shape (common fields + `_fields`), status agreement.
/// `_expect`: the sync status wanted (default: rc_expected()). In live mode a callback may still fail (no network,
/// no products set up): the result must then be SdkError with a RevenueCat error code.
function rc_check_call(_key, _fields = [], _expect = rc_expected())
{
    var _e = global.rc_calls[$ _key];
    if (!rc_check(_key + " was called", is_struct(_e))) return;
    rc_check(_key + " sync status", _e.status == _expect, $"{revenuecat_status_name(_e.status)}, wanted {revenuecat_status_name(_expect)}");
    rc_check(_key + " callback ran exactly once", _e.count == 1, $"{_e.count} times");
    var _r = _e.result;
    if (!is_struct(_r)) return;
    var _common = ["success", "status", "error_code", "error_message", "underlying_message"];
    var _missing = "";
    for (var _i = 0; _i < array_length(_common); _i++) if (!variable_struct_exists(_r, _common[_i])) _missing += _common[_i] + " ";
    for (var _i = 0; _i < array_length(_fields); _i++) if (!variable_struct_exists(_r, _fields[_i])) _missing += _fields[_i] + " ";
    if (!rc_check(_key + " result has every field", _missing == "", "missing " + _missing)) return;
    rc_check(_key + " success matches status", _r.success == (_r.status == RevenueCatStatus.Ok));
    if (_e.status != RevenueCatStatus.Ok)
        rc_check(_key + " result status = sync status", _r.status == _e.status, revenuecat_status_name(_r.status));
    else if (!_r.success)
        rc_check(_key + " failed result is an SdkError", _r.status == RevenueCatStatus.SdkError && _r.error_code >= 0, rc_result_text(_r));
    if (!_r.success) rc_check(_key + " failure has a message", _r.error_message != "");
}

/// Checks a sync-only call's status
function rc_check_sync(_name, _status, _expect = rc_expected())
{
    return rc_check(_name, _status == _expect, $"{revenuecat_status_name(_status)}, wanted {revenuecat_status_name(_expect)}");
}

// ---------------------------------------------------------------------------------------------------------------------
// Step runner: each demo page lists its scenario as steps. A step is a function(frames) that returns true when it
// is finished (frames: how many frames the step has been running). The autotest plays every step by itself; the
// "Run all" button does the same by hand. A step that returns nothing is finished at once.
// ---------------------------------------------------------------------------------------------------------------------

function RcSteps(_owner, _steps) constructor
{
    // Steps written in a Create event are already bound to the page; rc_wait() steps keep their own struct
    owner = _owner;
    steps = _steps;
    index = -1;
    frames = 0;
    finished = false;

    static start = function() { index = 0; frames = 0; finished = false; };
    static running = function() { return index >= 0 && !finished; };
    static update = function()
    {
        if (!running()) return;
        if (index >= array_length(steps)) { finished = true; return; }
        var _done = steps[index](frames);
        frames++;
        if (is_undefined(_done) || _done) { index++; frames = 0; }
        if (frames > 60 * 60) { rc_check("step " + string(index) + " finished in 60 s", false); index++; frames = 0; }
        if (index >= array_length(steps)) finished = true;
    };
}

/// A step that waits until the named calls have answered, then 10 more frames (so a second callback would show)
function rc_wait(_keys)
{
    return method({ keys: _keys, since: 0 }, function(_f)
    {
        if (_f == 0) since = 0;
        for (var _i = 0; _i < array_length(keys); _i++) if (!rc_call_done(keys[_i]) && _f < 60 * 30) { since = _f; return false; }
        return _f - since >= 10;
    });
}

// ---------------------------------------------------------------------------------------------------------------------
// Pages
// ---------------------------------------------------------------------------------------------------------------------

/// Sets up a page object: title, help text, buttons ([label, function] pairs) and its scenario steps
function rc_page_init(_title, _help, _buttons, _steps)
{
    title = _title;
    help = _help;
    buttons = _buttons;
    array_push(buttons, ["Run all (checks)", function() { global.rc_calls = {}; runner.start(); }]);
    runner = new RcSteps(self, _steps);
    global.rc_page_log = [];
    global.rc_calls = {};
    global.rc_page_done = false;
    rc_log(title + "  [" + rc_mode() + "]", RC_COL_ACCENT);
    if (global.rc_autotest) runner.start();
}

// ---------------------------------------------------------------------------------------------------------------------
// UI
// ---------------------------------------------------------------------------------------------------------------------

function rc_ui_text(_x, _y, _text, _col = RC_COL_TEXT, _halign = fa_left)
{
    draw_set_halign(_halign);
    draw_set_valign(fa_top);
    draw_set_colour(_col);
    draw_text(_x, _y, _text);
    draw_set_halign(fa_left);
}

function rc_ui_panel(_x, _y, _w, _h)
{
    draw_set_colour(RC_COL_PANEL);
    draw_set_alpha(0.92);
    draw_rectangle(_x, _y, _x + _w, _y + _h, false);
    draw_set_alpha(1);
}

/// A button; returns true on the frame it is clicked (or tapped). `_on` draws it highlighted.
function rc_ui_button(_x, _y, _w, _h, _label, _on = false)
{
    var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
    var _hot = point_in_rectangle(_mx, _my, _x, _y, _x + _w, _y + _h);
    draw_set_colour(_on ? RC_COL_ACCENT : (_hot ? RC_COL_BTN_HOT : RC_COL_BTN));
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, 8, 8, false);
    rc_ui_text(_x + _w / 2, _y + (_h - string_height("A")) / 2, _label, RC_COL_TEXT, fa_center);
    return _hot && device_mouse_check_button_pressed(0, mb_left);
}

/// A column of buttons from [label, function] pairs, at (x, y). Returns the bottom y.
function rc_ui_buttons(_x, _y, _w, _list)
{
    for (var _i = 0; _i < array_length(_list); _i++)
    {
        if (rc_ui_button(_x, _y, _w, 34, _list[_i][0])) _list[_i][1]();
        _y += 40;
    }
    return _y;
}

/// Title, help line and the page log (right panel)
function rc_draw_page(_title, _help)
{
    var _w = display_get_gui_width();
    rc_ui_text(24, 14, _title, RC_COL_ACCENT);
    rc_ui_text(24, 38, _help, RC_COL_DIM);
    if (os_type == os_ios || os_type == os_android)   // no ESC key there: a button
    {
        var _bx = _w - 190;
        draw_set_alpha(0.25);
        draw_roundrect(_bx, 4, _bx + 182, 50, false);
        draw_set_alpha(1);
        rc_ui_text(_bx + 91, 14, "Back to menu", RC_COL_DIM, fa_center);
        if (mouse_check_button_pressed(mb_left) && point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _bx, 0, _bx + 190, 54)) room_goto(rm_rc_menu);
    }
    else rc_ui_text(_w - 24, 14, "ESC / Back: menu", RC_COL_DIM, fa_right);

    var _px = 400, _py = 80;
    rc_ui_panel(_px, _py, _w - _px - 24, 590);
    var _y = _py + 10;
    for (var _i = 0; _i < array_length(global.rc_page_log); _i++)
    {
        var _l = global.rc_page_log[_i];
        rc_ui_text(_px + 12, _y, string_copy(_l.text, 1, 110), _l.col);
        _y += 24;
    }
}

/// Short text for a struct or array (one line, cut)
function rc_show(_v, _max = 90)
{
    var _s = json_stringify(_v);
    return string_length(_s) > _max ? string_copy(_s, 1, _max) + "..." : _s;
}
