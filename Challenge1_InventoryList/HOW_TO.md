# List Challenge 1 – Inventory List (How‑To)

**Goal:** Give the player an inventory that remembers which foods (apples and burgers) were picked up, limit it to 5 items, let the player eat items with **A** and **B**, and show the item count on screen.

**Main idea you are learning:** a `ds_list` is an ordered list of values. You create it once, keep its **id** in a variable, and then add, find, delete and count values with the `ds_list_*` functions.

**Video tutorial:** a narrated video (`Tutorial_Challenge1_InventoryList.mp4`, with `.srt` subtitles) walks through the same steps with code and gameplay demos. It is not included in the Git repository to keep it small, so ask the author if you need a copy.

**Open the finished project:** `Challenge1_InventoryList/InventoryList.yyp` in GameMaker. If GameMaker asks to upgrade or convert the project, say **Yes**. Press **F5** to run it.

---

## 0. Background: the list functions we use

| Function | What it does | Where we use it |
|---|---|---|
| `ds_list_create()` | Makes a new empty list and **returns its id** | Player Create |
| `ds_list_add(id, val)` | Adds a value to the end of the list | Collision events |
| `ds_list_size(id)` | Returns how many values are in the list | Collisions (limit) and Draw |
| `ds_list_find_index(id, val)` | Returns the position of `val`, or **-1** if it isn't there | Key A / Key B |
| `ds_list_delete(id, pos)` | Removes the value at that position. Everything after it moves up | Key A / Key B |
| `ds_list_find_value(id, pos)` | Returns the value stored at that position | Draw (extra) |
| `ds_list_destroy(id)` | Frees the list's memory | Player Clean Up |

Positions (indexes) start at **0**. After adding "apple", "burger", "apple", the list looks like this:

| index | value |
|---|---|
| 0 | apple |
| 1 | burger |
| 2 | apple |

---

## 1. Set up the starting game (what the start file gave you)

The original start file (`AppleBurgerListStart.gmk`) is an old GameMaker 8 file, so the same setup was rebuilt for the current GameMaker IDE.

### 1.1 Create the project
1. **File → New Project → GML** (not GameMaker Language Visual), and name it `InventoryList`.
   *Why:* the challenge has to be written in GML code.

### 1.2 Create the sprites
In the Asset Browser, right‑click **Sprites → Create → Sprite** three times:

| Sprite | Size | Origin |
|---|---|---|
| `s_player` | 32×32 | Middle Centre |
| `s_apple` | 32×32 | Middle Centre |
| `s_burger` | 32×32 | Middle Centre |

Draw something simple in each one with **Edit Image**.
*Why:* objects need a sprite so they can be seen and, more importantly, so GameMaker has a **collision mask** for detecting when the player touches food. A centred origin makes the player's `x/y` its middle, which keeps the "stay inside the room" code simple.

### 1.3 Create the objects
Right‑click **Objects → Create → Object**:

| Object | Sprite | Purpose |
|---|---|---|
| `o_player` | `s_player` | Moves, collects and eats food, **owns the inventory list** |
| `o_apple` | `s_apple` | Food. It needs no code |
| `o_burger` | `s_burger` | Food. It needs no code |
| `o_draw` | *(none)* | Only draws the HUD text (part d) |

*Why give the food no code?* The player does all the work. The food objects only need to exist so the player can collide with them.

### 1.4 Player movement (Step event)
`o_player` → **Add Event → Step → Step**:

```gml
var _h = keyboard_check(vk_right) - keyboard_check(vk_left);
var _v = keyboard_check(vk_down) - keyboard_check(vk_up);
x += _h * move_speed;
y += _v * move_speed;

x = clamp(x, sprite_width / 2, room_width - sprite_width / 2);
y = clamp(y, sprite_height / 2, room_height - sprite_height / 2);

if (message_timer > 0) {
    message_timer -= 1;
}
```
*Why:* `keyboard_check` returns 1 (held) or 0 (not held), so `right - left` gives -1, 0 or +1, which is the direction. `clamp` stops the player leaving the room. The timer makes on‑screen messages disappear after a while (used in part c).

### 1.5 Build the room
Rename `Room1` to `rm_challenge` and set it to 800×600. On the **Instances** layer, place one `o_player`, one `o_draw`, and several apples and burgers.
*Why:* `o_draw` has to be in the room or its Draw event never runs.

---

## 2. Part a) Add food to a list when touched

### Step a1 – Create the list in the player's Create event
`o_player` → **Add Event → Create**:

```gml
inventory = ds_list_create();
max_items = 5;
move_speed = 4;
message = "Walk over apples and burgers to collect them!";
message_timer = room_speed * 3;
```
*Why here?* The Create event runs **once** when the player appears. That's exactly when the inventory should start, empty. Creating it in Step would make a new list every frame (a memory leak and a lost inventory).
*Why store the id?* `ds_list_create()` returns a number (the list's id). Every other list function needs that id, so we keep it in the instance variable `inventory`.

### Step a2 – Collision with an apple
`o_player` → **Add Event → Collision → o_apple** (first version, before part b):

```gml
ds_list_add(inventory, "apple");
instance_destroy(other);
```
*Why `other`?* In a collision event, `other` is the instance we bumped into, so this apple is destroyed and the rest are left alone.
*Why a string?* The challenge asks for the **word** "apple". Storing words lets us search for them later with `ds_list_find_index`.

### Step a3 – Collision with a burger
Do the same thing in **Collision → o_burger** with the word `"burger"`.

**Test:** run the game. Food disappears when you walk over it.

---

## 3. Part b) Only carry 0–5 items

Wrap the collision code in a size check. Final **Collision → o_apple**:

```gml
if (ds_list_size(inventory) < max_items) {
    ds_list_add(inventory, "apple");
    instance_destroy(other);
} else {
    message = "Your inventory is full!";
    message_timer = room_speed;
}
```
And the same in **Collision → o_burger** with `"burger"`.

*Why `<` and not `<=`?* If the list already has 5 items, `5 < 5` is false, so nothing is collected. With 0–4 items we can still add one, which gives a maximum of 5.
*Why check **before** destroying?* When the player is full, the food has to stay in the room. Doing the check first means we neither destroy it nor add it.
*Why use `max_items` instead of `5`?* It names the rule, and you only have to change it in one place.
*The "full" message* is a small extra so the player knows why nothing happened.

**Test:** collect 5 items. The 6th stays on the ground.

---

## 4. Part c) Eat an apple (A) or a burger (B)

`o_player` → **Add Event → Key Pressed → Letters → A**:

```gml
var _pos = ds_list_find_index(inventory, "apple");

if (_pos == -1) {
    message = "You have no apples!";
} else {
    ds_list_delete(inventory, _pos);
    message = "Just ate an apple!";
}
message_timer = room_speed * 2;
```
Then the same in **Key Pressed → B** using `"burger"` and the burger messages.

*Why **Key Pressed** and not Key Down?* Key Pressed fires once per press. Key Down fires every frame while the key is held, which would eat your whole inventory in a fraction of a second.
*Why `find_index` and then `delete`?* `ds_list_find_index` tells us **where** the first "apple" is. `ds_list_delete` needs a **position**, so we pass it the index we just found. Only one apple is removed, and burgers are left alone.
*Why check `-1`?* -1 means "not found". Deleting position -1 would be wrong, so we show "You have no apples!" instead.
*Why on‑screen text instead of `show_message`?* `show_message()` also works and matches the old course, but it opens a pop‑up that pauses the game. Here we store the text in `message` and `o_draw` draws it. If you want the pop‑up, replace the `message = ...` lines with `show_message("You have no apples!");` and so on.

**Test:** press A with no apples and you see "You have no apples!". Collect an apple, press A, and it's eaten. You can only eat what you collected.

---

## 5. Part d) Draw the list size in a draw object

`o_draw` → **Add Event → Draw → Draw**:

```gml
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(16, 16, "Arrow keys: move    A: eat apple    B: eat burger");

if (instance_exists(o_player)) {
    var _size = ds_list_size(o_player.inventory);
    draw_text(16, 40, "Items carried: " + string(_size) + " / " + string(o_player.max_items));

    for (var _i = 0; _i < _size; _i++) {
        var _item = ds_list_find_value(o_player.inventory, _i);
        draw_text(16, 70 + _i * 20, string(_i) + ": " + _item);
    }

    if (o_player.message_timer > 0) {
        draw_set_halign(fa_center);
        draw_set_colour(c_yellow);
        draw_text(room_width / 2, room_height - 40, o_player.message);
    }
}
```
*Why a separate draw object?* The challenge asks for one, and it keeps the HUD code apart from the gameplay code.
*Why `o_player.inventory`?* The list id lives in the player, and `object.variable` reads it from another object.
*Why `instance_exists`?* It stops a crash if there is no player.
*Why `string(_size)`?* `draw_text` needs text, so the number is converted before joining it with `+`.
*Extra:* the `for` loop uses `ds_list_find_value` to print every item with its index, so you can watch the list change and see items shift up after a delete.

**Test:** the number goes up as you collect and down as you eat.

---

## 6. Clean up the list (good habit)

`o_player` → **Add Event → Clean Up**:

```gml
ds_list_destroy(inventory);
```
*Why:* lists are not freed automatically. Clean Up runs when the instance is destroyed **or** when the room or game ends, so this is the safest place to free the memory.

---

## 7. Final checklist
- [ ] Touching food destroys it and adds its word to the list (a)
- [ ] You can never carry more than 5 items, and extra food stays in the room (b)
- [ ] A and B eat only what you collected, with a message when you have none (c)
- [ ] The HUD count goes up and down (d)
- [ ] The list is destroyed in Clean Up

## Files in this project
| File | Event |
|---|---|
| `objects/o_player/Create_0.gml` | Create (list created) |
| `objects/o_player/Step_0.gml` | Step (movement) |
| `objects/o_player/Collision_o_apple.gml` | Collision with apple |
| `objects/o_player/Collision_o_burger.gml` | Collision with burger |
| `objects/o_player/KeyPress_65.gml` | Key Pressed A (65 = 'A') |
| `objects/o_player/KeyPress_66.gml` | Key Pressed B (66 = 'B') |
| `objects/o_player/CleanUp_0.gml` | Clean Up |
| `objects/o_draw/Draw_0.gml` | Draw (HUD) |
