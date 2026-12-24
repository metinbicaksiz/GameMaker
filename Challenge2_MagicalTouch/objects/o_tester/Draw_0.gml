/// @description Show instructions and the list size
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(16, 16, "Arrow keys: move    D: destroy the touched apples");
draw_text(16, 40, "Apples remembered in list: " + string(ds_list_size(global.apples)));
