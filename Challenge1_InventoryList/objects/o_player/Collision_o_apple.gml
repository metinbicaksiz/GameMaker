/// @description Pick up an apple
// Part b) Only collect if we are carrying fewer than max_items (5).
if (ds_list_size(inventory) < max_items) {
    // Part a) Add the word "apple" to the list and destroy the apple we touched.
    ds_list_add(inventory, "apple");
    instance_destroy(other);   // "other" is the apple instance we collided with
} else {
    message = "Your inventory is full!";
    message_timer = room_speed;
}
