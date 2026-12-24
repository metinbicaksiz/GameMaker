/// @description Movement and message timer
// Arrow keys move the player. keyboard_check returns true (1) or false (0),
// so right - left gives -1, 0 or 1.
var _h = keyboard_check(vk_right) - keyboard_check(vk_left);
var _v = keyboard_check(vk_down) - keyboard_check(vk_up);
x += _h * move_speed;
y += _v * move_speed;

// Keep the player inside the room.
x = clamp(x, sprite_width / 2, room_width - sprite_width / 2);
y = clamp(y, sprite_height / 2, room_height - sprite_height / 2);

// Count the message down so it disappears after a while.
if (message_timer > 0) {
    message_timer -= 1;
}
