# List Challenge 2 – Magical Touch (How‑To)

**Goal:** Every apple the player touches is remembered by storing its **instance id** in a global list. Pressing **D** destroys the remembered apples in the order you touched them: first one at a time, and then (part e) all of them using **recursion**.

**Main idea you are learning:** lists can hold **numbers**, and every instance in the room has a unique id. By storing ids you can "remember" specific objects and act on them later with `with (id)`.

**Video tutorial:** a narrated video (`Tutorial_Challenge2_MagicalTouch.mp4`, with `.srt` subtitles) walks through the same steps with code and gameplay demos. It is not included in the Git repository to keep it small, so ask the author if you need a copy.

**Open the finished project:** `Challenge2_MagicalTouch/MagicalTouch.yyp` in GameMaker. If it asks to upgrade or convert the project, say **Yes**. Press **F5**, touch some apples (they turn aqua), then press **D**.

---

## 0. Background

| Function / keyword | Used for |
|---|---|
| `global.apples = ds_list_create()` | A list that **any** object or script can reach |
| `other.id` | The id of the instance we collided with |
| `ds_list_find_index(list, val)` | Is the id already stored? (-1 = no) |
| `ds_list_add(list, val)` | Remember a new id |
| `ds_list_size(list)` | How many ids are stored |
| `ds_list_find_value(list, 0)` | The **first** stored id (index 0) |
| `with (id) { ... }` | Run code **as** that instance, e.g. destroy it |
| `ds_list_delete(list, 0)` | Remove the first id. The rest move up one position |

---

## 1. Set up the starting game (what the start file gave you)

The original `L11-01-X2Start.gmk` is an old GameMaker 8 file, so the setup was rebuilt for the current IDE.

1. **New Project → GML**, named `MagicalTouch`.
2. **Sprites:** `s_player` and `s_apple`, both 32×32 with origin **Middle Centre**.
   *Why:* sprites give the objects a collision mask so touching can be detected.
3. **Objects:**

| Object | Sprite | Purpose |
|---|---|---|
| `o_player` | `s_player` | Moves with the arrow keys and touches apples |
| `o_apple` | `s_apple` | Has no code |
| `o_tester` | *(none)* | Creates the global list and listens for **D** |

4. **Player movement:** `o_player` → **Step**:
```gml
var _h = keyboard_check(vk_right) - keyboard_check(vk_left);
var _v = keyboard_check(vk_down) - keyboard_check(vk_up);
x += _h * 4;
y += _v * 4;

x = clamp(x, sprite_width / 2, room_width - sprite_width / 2);
y = clamp(y, sprite_height / 2, room_height - sprite_height / 2);
```
5. **Room** `rm_challenge` (800×600): place `o_tester`, `o_player` and a grid of apples.
   **Important:** in the room's **Instance Creation Order**, `o_tester` must be **first**.
   *Why:* `o_tester` creates `global.apples`. If something used the list before it existed, the game would crash with "variable not set".

---

## 2. Part a) Create a global list

`o_tester` → **Add Event → Create**:

```gml
global.apples = ds_list_create();
```
*Why `global.`?* The player (collision), the tester (key press) and the script all need the **same** list. A normal instance variable would belong to one object only. A global variable is shared by everything.
*Why in `o_tester`'s Create?* It runs once at the start of the room, so the list is created exactly once.

Also add `o_tester` → **Clean Up**:
```gml
ds_list_destroy(global.apples);
```
*Why:* lists aren't freed automatically, so this frees the memory when the room or game ends.

---

## 3. Part b) Remember each apple once

`o_player` → **Add Event → Collision → o_apple**:

```gml
var _apple_id = other.id;

if (ds_list_find_index(global.apples, _apple_id) == -1) {
    ds_list_add(global.apples, _apple_id);
    other.image_blend = c_aqua;
}
```
*Why `other.id`?* In a collision event, `other` is the apple we're touching, and `.id` is its unique number. That number is what we store.
*Why check `find_index == -1` first?* The collision event runs **every frame** while you overlap the apple. Without the check, the same id would be added dozens of times. -1 means "not in the list yet", so we only add it then.
*Why tint it aqua?* It's an extra, not in the original brief: you can see which apples have been "magically touched" and are waiting to be destroyed. That makes testing easier.

**Test:** walk across some apples. They turn aqua, and the HUD count (step 5b) goes up once per apple.

---

## 4. Part c) The `destroyFirstApple` script

Right‑click **Scripts → Create → Script**, name it `destroyFirstApple`. In current GameMaker a script is a file that **declares functions**, so the code goes inside `function destroyFirstApple() { ... }`.

First version (one apple per press):

```gml
function destroyFirstApple() {
    if (ds_list_size(global.apples) == 0) {
        exit;
    }

    var _apple_id = ds_list_find_value(global.apples, 0);

    with (_apple_id) {
        instance_destroy();
    }

    ds_list_delete(global.apples, 0);
}
```
*Why check the size first?* With an empty list there's nothing to destroy, and reading position 0 would give `undefined`. `exit` leaves the function straight away.
*Why index 0?* `ds_list_add` always adds to the **end**, so index 0 holds the **oldest**, first‑touched apple. Taking from the front gives the "in the order you added them" behaviour (first in, first out).
*Why `with (_apple_id)`?* `with` runs the block **as that exact instance**, so `instance_destroy()` destroys that apple and not the tester.
*Why `ds_list_delete(..., 0)` afterwards?* The apple is gone, so its id must leave the list. The remaining ids shift up and the next apple is now at index 0, ready for the next press.

---

## 5. Part d) Run it from o_tester with the D key

`o_tester` → **Add Event → Key Pressed → Letters → D**:

```gml
destroyFirstApple();
```
*Why Key Pressed?* It fires once per press, so in the part c version each press destroys exactly one apple.

### 5b. (Extra) A HUD to see the list
`o_tester` → **Draw**:
```gml
draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(16, 16, "Arrow keys: move    D: destroy the touched apples");
draw_text(16, 40, "Apples remembered in list: " + string(ds_list_size(global.apples)));
```
*Why:* you can see the list grow when you touch apples and shrink when you press D.

**Test (part d):** touch several apples, then press D repeatedly. They disappear **one per press, in the order you touched them**.

---

## 6. Part e) Recursion – destroy them all with one press

Add this at the **end** of the function, after the `ds_list_delete` line:

```gml
    if (ds_list_size(global.apples) > 0) {
        destroyFirstApple();
    }
```
Final script (`scripts/destroyFirstApple/destroyFirstApple.gml`):

```gml
function destroyFirstApple() {
    if (ds_list_size(global.apples) == 0) {
        exit;
    }

    var _apple_id = ds_list_find_value(global.apples, 0);

    with (_apple_id) {
        instance_destroy();
    }

    ds_list_delete(global.apples, 0);

    if (ds_list_size(global.apples) > 0) {
        destroyFirstApple();
    }
}
```
*What is recursion?* The function **calls itself**. Each call destroys one apple and makes the list one shorter, then calls itself again while apples remain.
*Why doesn't it loop forever?* Every call removes one item, so the list eventually hits size 0. The `> 0` check (and the `== 0` exit at the top) is the **stopping condition**. A recursive function always needs one.
*Same result as a loop:* `while (ds_list_size(global.apples) > 0) { ... }` would also work. Recursion is shown here because the challenge is about learning the idea.

**Test (part e):** touch several apples and press D once. They all vanish.

> Note: once part e is added, the one‑at‑a‑time behaviour from part d is gone. That's expected, because the brief builds part e on top of part d.

---

## 7. Final checklist
- [ ] `global.apples` is created once in `o_tester` Create (a)
- [ ] Touching an apple adds its id only once (b)
- [ ] `destroyFirstApple` destroys the oldest touched apple with `with` and removes its id (c)
- [ ] D in `o_tester` calls the script (d)
- [ ] The script calls itself while the list isn't empty, so one press clears all touched apples (e)
- [ ] Untouched apples are never destroyed
- [ ] The list is destroyed in Clean Up

## Files in this project
| File | Event |
|---|---|
| `objects/o_tester/Create_0.gml` | Create (global list) |
| `objects/o_tester/KeyPress_68.gml` | Key Pressed D (68 = 'D') |
| `objects/o_tester/Draw_0.gml` | Draw (HUD) |
| `objects/o_tester/CleanUp_0.gml` | Clean Up |
| `objects/o_player/Step_0.gml` | Step (movement) |
| `objects/o_player/Collision_o_apple.gml` | Collision with apple |
| `scripts/destroyFirstApple/destroyFirstApple.gml` | The recursive script |
