# GameMaker

A collection of small games and programming challenges built in **GameMaker** using **GML** (GameMaker Language).

Each game lives in its own folder as a self-contained GameMaker project. Most folders also include a `HOW_TO.md` walkthrough that explains every step and the reasoning behind it.

> Narrated video tutorials (`.mp4` with `.srt` subtitles) were made for each game but are kept out of the repository to keep it small.

## Games

| # | Game | Description |
|---|------|-------------|
| 1 | [Inventory List](Challenge1_InventoryList/) | Walk around and collect apples and burgers into an inventory held in a `ds_list`. You can carry up to 5 items, eat them with **A** (apple) and **B** (burger), and a HUD shows what you're carrying. |
| 2 | [Magical Touch](Challenge2_MagicalTouch/) | Touch apples to "mark" them (they turn aqua). Their instance ids go into a global list. Press **D** and a recursive script destroys every marked apple in the order you touched them. |

## Opening a project

1. Install [GameMaker](https://gamemaker.io/).
2. Open the `.yyp` file inside the game's folder (for example, `Challenge1_InventoryList/InventoryList.yyp`).
3. If GameMaker asks to upgrade or convert the project, choose **Yes**.
4. Press **F5** to run.

## Repository layout

```
GameMaker/
├── Challenge1_InventoryList/   # Game 1 project and HOW_TO.md
├── Challenge2_MagicalTouch/    # Game 2 project and HOW_TO.md
├── LICENSE
└── README.md
```

New games are added as new top-level folders, and a row is added to the table above.

## License

Released under the GNU General Public License v3.0. See [LICENSE](LICENSE).
