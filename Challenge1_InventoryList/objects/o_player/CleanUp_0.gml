/// @description Free the list's memory
// Lists are not removed automatically when the instance is destroyed or the
// game ends, so we destroy it ourselves to avoid a memory leak.
ds_list_destroy(inventory);
