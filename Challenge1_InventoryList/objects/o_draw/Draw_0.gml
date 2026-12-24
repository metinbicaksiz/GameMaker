/// @description Draw the inventory HUD
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(16, 16, "Arrow keys: move    A: eat apple    B: eat burger");

if (instance_exists(o_player)) {
    // Part d) Find the size of the list and draw it to the screen.
    var _size = ds_list_size(o_player.inventory);
    draw_text(16, 40, "Items carried: " + string(_size) + " / " + string(o_player.max_items));

    // Extra: show every item in the list with its index position.
    for (var _i = 0; _i < _size; _i++) {
        var _item = ds_list_find_value(o_player.inventory, _i);
        draw_text(16, 70 + _i * 20, string(_i) + ": " + _item);
    }

    // Feedback message from the player (e.g. "Just ate an apple!").
    if (o_player.message_timer > 0) {
        draw_set_halign(fa_center);
        draw_set_colour(c_yellow);
        draw_text(room_width / 2, room_height - 40, o_player.message);
    }
}
