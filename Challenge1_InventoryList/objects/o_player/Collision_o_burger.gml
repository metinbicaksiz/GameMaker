/// @description Pick up a burger
// Part b) Only collect if we are carrying fewer than max_items (5).
if (ds_list_size(inventory) < max_items) {
    // Part a) Add the word "burger" to the list and destroy the burger we touched.
    ds_list_add(inventory, "burger");
    instance_destroy(other);   // "other" is the burger instance we collided with
} else {
    message = "Your inventory is full!";
    message_timer = room_speed;
}
