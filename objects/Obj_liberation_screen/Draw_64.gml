var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
var panel_x = gui_w * 0.5;
var panel_y = gui_h * 0.5;
var panel_w = 520;
var panel_h = 420;
var left = panel_x - panel_w * 0.5;
var top = panel_y - panel_h * 0.5;

draw_set_alpha(0.82);
draw_set_colour(c_black);
draw_rectangle(left, top, left + panel_w, top + panel_h, false);
draw_set_alpha(1);

draw_set_font(Fnt_textbox);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(c_white);
draw_text(panel_x, top + 32, "Liberation");
draw_text(panel_x, top + 64, "Keys: " + string(global.key_wallet) + "   Cameras: " + string(global.cam_wallet));

draw_set_halign(fa_left);

for (var i = 0; i < array_length(global.skin_names); i++) {
    var row_y = top + 108 + i * 34;
    var is_selected = (i == selected_skin);
    var is_equipped = (i == global.equipped_skin);
    var unlocked = global.skin_unlocked[i];

    if (is_selected) {
        draw_set_colour(make_colour_rgb(70, 70, 70));
        draw_rectangle(left + 28, row_y - 14, left + panel_w - 28, row_y + 14, false);
    }

    draw_set_colour(global.skin_tints[i]);
    draw_rectangle(left + 44, row_y - 8, left + 60, row_y + 8, false);

    draw_set_colour(c_white);
    var status = "Locked";
    if (unlocked) {
        status = is_equipped ? "Equipped" : "Unlocked";
    }

    var cost = string(global.skin_key_costs[i]) + "K / " + string(global.skin_cam_costs[i]) + "C";
    draw_text(left + 76, row_y, global.skin_names[i]);
    draw_text(left + 250, row_y, cost);
    draw_text(left + 370, row_y, status);
}

draw_set_halign(fa_center);
var footer = "Enter/A: buy or equip    Esc/B: back";
if (message_timer > 0) {
    footer = message;
}
draw_set_colour(c_white);
draw_text(panel_x, top + panel_h - 34, footer);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
