/// @function destroyFirstApple()
/// @description Destroys the first apple stored in global.apples, then calls
///              itself again until the list is empty (recursion).
function destroyFirstApple() {
    // Part c) How many ids are stored? If none, just exit.
    if (ds_list_size(global.apples) == 0) {
        exit;
    }

    // The first id is always at index position 0.
    var _apple_id = ds_list_find_value(global.apples, 0);

    // "with" runs the code inside as that instance, so it destroys itself.
    with (_apple_id) {
        instance_destroy();
    }

    // Remove the id from the list; everything below shifts up one position.
    ds_list_delete(global.apples, 0);

    // Part e) If there are still apples left, call this script again.
    if (ds_list_size(global.apples) > 0) {
        destroyFirstApple();
    }
}
