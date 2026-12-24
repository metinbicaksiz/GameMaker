/// @description Eat an apple
// Part c) Find where "apple" is in the list. -1 means it is not in the list.
var _pos = ds_list_find_index(inventory, "apple");

if (_pos == -1) {
    message = "You have no apples!";
} else {
    // We know exactly where the apple is, so delete that index position.
    ds_list_delete(inventory, _pos);
    message = "Just ate an apple!";
}
message_timer = room_speed * 2;
