/// @description Eat a burger
// Part c) Find where "burger" is in the list. -1 means it is not in the list.
var _pos = ds_list_find_index(inventory, "burger");

if (_pos == -1) {
    message = "You have no burgers!";
} else {
    // We know exactly where the burger is, so delete that index position.
    ds_list_delete(inventory, _pos);
    message = "Just ate a burger!";
}
message_timer = room_speed * 2;
