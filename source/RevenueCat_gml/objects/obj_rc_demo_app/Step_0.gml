if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace))
{
    if (room != rm_rc_menu) room_goto(rm_rc_menu);
    else if (os_type != os_android && os_type != os_ios) game_end();
}

if (!global.rc_autotest) exit;

if (autotest_index < 0)
{
    if (--autotest_timer > 0) exit;
}
else
{
    autotest_page_frames++;
    if (!global.rc_page_done && autotest_page_frames < 60 * 300) exit;
    if (!global.rc_page_done) rc_check("page finished in 5 minutes", false);
    screen_save(game_save_id + "gmrevenuecat_autotest_" + room_get_name(room) + ".png");
}

autotest_index++;
if (autotest_index < array_length(autotest_rooms))
{
    global.rc_page_done = false;
    autotest_page_frames = 0;
    room_goto(autotest_rooms[autotest_index]);
}
else
{
    rc_log($"done pass={global.rc_pass} fail={global.rc_fail}");
    game_end();
}
