/// @description Remember the apple's id
// Part b) Get the id of the apple we are touching.
var _apple_id = other.id;

// ds_list_find_index returns -1 when the value is NOT in the list.
// Collision runs every step while overlapping, so this check stops the
// same apple being added again and again.
if (ds_list_find_index(global.apples, _apple_id) == -1) {
    ds_list_add(global.apples, _apple_id);

    // Extra: tint the apple so we can see it has been "magically touched".
    other.image_blend = c_aqua;
}
