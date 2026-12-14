/// Offerings: what to sell, set up in the RevenueCat dashboard (offerings > packages > store products).
rc_page_init("Offerings & purchase", "Get offerings, then buy a package of the current offering (sandbox / test accounts only).",
[
    ["Get offerings", function() { rc_call("offerings", function(_cb) { return revenuecat_get_offerings(_cb); }); }],
    ["Offering for placement 'gmrc_demo'", function() { rc_call("placement", function(_cb) { return revenuecat_get_current_offering_for_placement("gmrc_demo", _cb); }); }],
    ["Sync attributes + offerings", function() { rc_call("sync_offerings", function(_cb) { return revenuecat_sync_attributes_and_offerings_if_needed(_cb); }); }],
    ["Get products of the offering", function() { var _ids = product_ids(); rc_call("products", method({ ids: _ids }, function(_cb) { return revenuecat_get_products(ids, _cb); })); }],
],
[
    function()
    {
        rc_call("offerings", function(_cb) { return revenuecat_get_offerings(_cb); });
        rc_call("placement", function(_cb) { return revenuecat_get_current_offering_for_placement("gmrc_demo", _cb); });
        rc_call("sync_offerings", function(_cb) { return revenuecat_sync_attributes_and_offerings_if_needed(_cb); });
    },
    rc_wait(["offerings", "placement", "sync_offerings"]),
    function()
    {
        rc_check_call("offerings", ["offerings"]);
        rc_check_call("placement", ["offering"]);
        rc_check_call("sync_offerings", ["offerings"]);
        var _r = rc_call_result("offerings");
        if (is_struct(_r) && _r.success)
        {
            rc_check("offerings has all", is_struct(_r.offerings.all));
            var _cur = _r.offerings.current;
            if (is_struct(_cur))
            {
                rc_check("current offering has packages", is_array(_cur.packages));
                if (array_length(_cur.packages) > 0)
                {
                    var _p = _cur.packages[0];
                    rc_check("a package has its product and price", is_struct(_p.product) && is_string(_p.product.price_string) && is_numeric(_p.product.price),
                        _p.identifier + " " + _p.product.price_string);
                    rc_check("revenuecat_find_package finds it", revenuecat_find_package(_cur, _p.identifier) == _p);
                }
            }
            else rc_log("No current offering: set one in the RevenueCat dashboard.", RC_COL_DIM);
        }
        var _ids = product_ids();
        rc_call("products", method({ ids: _ids }, function(_cb) { return revenuecat_get_products(ids, _cb); }));
    },
    rc_wait(["products"]),
    function()
    {
        rc_check_call("products", ["products"]);
        var _r = rc_call_result("products");
        if (is_struct(_r) && _r.success && array_length(_r.products) > 0)
        {
            var _p = _r.products[0];
            rc_check("a product has id, title, price", is_string(_p.identifier) && is_string(_p.title) && is_numeric(_p.price_amount_micros), _p.identifier);
        }
    },
]);

/// Product ids of the current offering (or a placeholder when there is none)
product_ids = function()
{
    var _ids = [];
    var _o = global.rc_offerings;
    if (is_struct(_o) && is_struct(_o.current))
        for (var _i = 0; _i < array_length(_o.current.packages); _i++) array_push(_ids, _o.current.packages[_i].product.identifier);
    if (array_length(_ids) == 0) _ids = ["gmrc_demo_product"];
    return _ids;
};

draw_extra = function(_x, _y)
{
    var _r = rc_call_result("offerings");
    if (is_struct(_r) && _r.success) global.rc_offerings = _r.offerings;
    var _o = global.rc_offerings;
    if (!is_struct(_o) || !is_struct(_o.current)) { rc_ui_text(_x, _y, "No current offering yet.", RC_COL_DIM); return; }
    var _cur = _o.current;
    rc_ui_text(_x, _y, "offering '" + _cur.identifier + "': tap to buy", RC_COL_DIM);
    _y += 24;
    for (var _i = 0; _i < min(array_length(_cur.packages), 6); _i++)
    {
        var _p = _cur.packages[_i];
        if (rc_ui_button(_x, _y, 352, 32, _p.identifier + "  " + _p.product.price_string))
        {
            rc_call("purchase", method({ off: _cur.identifier, pkg: _p.identifier }, function(_cb) { return revenuecat_purchase_package(off, pkg, undefined, _cb); }));
        }
        _y += 38;
    }
    var _pr = rc_call_result("purchase");
    if (is_struct(_pr))
        rc_ui_text(_x, _y, _pr.success ? "Bought: " + _pr.transaction.product_identifier : (_pr.user_cancelled ? "Cancelled" : rc_result_text(_pr)), _pr.success ? RC_COL_OK : RC_COL_DIM);
};
