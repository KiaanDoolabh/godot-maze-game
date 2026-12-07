# Maze Game (Godot 4)

A 2D top-down maze game built in **Godot 4.7** by a team for **ECEN 4273 – Software Engineering** at Oklahoma State University (Fall 2026). Each new game builds a random maze. Patrolling enemies roam the corridors, and the player collects coins, gems and stars on the way to the exit. Features were planned as tasks, built on feature branches and merged through pull requests.

> This is my copy of the team repository (originally `klayt19/software-engineering-game`), with its full commit history and branches.

## Features

| Feature | Files | Author |
|---|---|---|
| Player character with WASD movement and idle/walk animations | `scenes/player.tscn`, `scripts/player.gd` | Klayton Madole |
| Random maze walls and patrolling enemies | `scripts/maze_generator.gd`, `scripts/patrol_enemy.gd` | Klayton Madole |
| Start screen | `scenes/main.tscn` | Grant Adamson |
| **Collectibles**: three types with pickup and an on-screen counter | `scripts/collectible.gd`, `scripts/collectible_manager.gd`, `scenes/collectible.tscn` | **Kiaan Doolabh** |

### My part: collectibles
- Three types (Coin, Gem, Star), each drawn in code with Godot's `_draw()` API. Coins look like they spin, gems and stars bob up and down. No sprite files are needed.
- `collectible_manager.gd` places a configurable number of each type in random maze cells, never on the start or exit cell. It counts them per type, and its `count_changed` signal keeps the HUD counter up to date.
- Pickups use `Area2D` overlap signals, so collecting one is decoupled from the player script.

## Running

Open `project.godot` in Godot 4.7 or newer and press **F5**.

## Credits

Team: Klayton Madole, Grant Adamson, Kiaan Doolabh. The character sprites in `assets/` are third-party pixel-art packs.
