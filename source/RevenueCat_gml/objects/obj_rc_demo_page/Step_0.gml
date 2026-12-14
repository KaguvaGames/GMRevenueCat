runner.update();
if (runner.finished && !global.rc_page_done)
{
    global.rc_page_done = true;
    rc_log($"page done: {global.rc_pass} passed, {global.rc_fail} failed so far", global.rc_fail ? RC_COL_BAD : RC_COL_OK);
}
