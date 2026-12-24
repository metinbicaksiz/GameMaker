/// @description Set up the inventory list
// Part a) Create the inventory list. ds_list_create() returns the list's id,
// and we keep that id in a variable so we can use the list later.
inventory = ds_list_create();

// Part b) The most items the player is allowed to carry.
max_items = 5;

// Movement speed in pixels per step.
move_speed = 4;

// On-screen feedback message (drawn by o_draw) and how many steps it stays visible.
message = "Walk over apples and burgers to collect them!";
message_timer = room_speed * 3;
