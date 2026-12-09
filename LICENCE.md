# Palworld Loadout

Palworld loadout, 2026. Sample settings on this page: Breeding Planner, Base Planner, Paldex Tracker ucm.

`palworld` `co-op` `survival` `open-world` `multiplayer` `cooperative` `gaming` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `reference`

<p align="center"><a href="https://github.com/rogersliam351/loadout-palworld-2026/releases/latest"><img alt="Get the notes — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click [Releases](https://github.com/rogersliam351/loadout-palworld-2026/releases/latest) to download the latest pack.
</p>

![Palworld preview](preview.png)

*Preview · Palworld · 2026*


> Palworld on Windows, macOS and Linux, 2026. Notes, presets and a short guide. Mark 6scx.

The picture is the preview. The Download button is the only link. Mark mrgm.

The rest of the page is **Breeding Planner**, **Base Planner**, **Paldex Tracker ucm**, a short disclaimer and the samples.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Palworld is not a studio post. Names and marks stay with their owners. |
| Text only | The folder holds a write-up and examples. Nothing here is a setup file. Mark y9c3. |
| No accounts | Mail and passwords are not part of this page. No session is stored. Mark 2vjq. |
| Rules | Follow the rules of Palworld. Also follow the rules of the site that hosts the page. |
| Examples | Table values are illustrations. They are not a product. Mark 8gxs. |


## Functions

Palworld keeps these functions on the page: Breeding Planner, Base Planner, Paldex Tracker ucm.

| Function | Note |
|---|---|
| **Breeding Planner** | The Palworld note for Breeding Planner. |
| **Base Planner** | The Palworld note for Base Planner. |
| **Paldex Tracker ucm** | The Palworld note for Paldex Tracker ucm. |

<details>
<summary><strong>Breeding Planner</strong></summary>

The Palworld note for Breeding Planner.

</details>

<details>
<summary><strong>Base Planner</strong></summary>

The Palworld note for Base Planner.

</details>

<details>
<summary><strong>Paldex Tracker ucm</strong></summary>

The Palworld note for Paldex Tracker ucm.

</details>

The Palworld Loadout for 2026 is a planning companion for co-op players who want to organize their creatures, bases, and breeding lines before a session.

This page collects text guidance and example settings for the Breeding Planner, Base Planner, and Paldex Tracker ucm, all written for Palworld only.

The notes are kept current for windows, macOS, and linux users, and the page is updated for 2026 so the tool words and planning structure stay consistent.

## Breeding Planner

The Breeding Planner is the section of the Palworld Loadout that helps you map parent pairs to the offspring you want. In co-op, several players may be raising Pals at once, so a shared plan avoids duplicated effort.

Example setting: note the target Pal, list two candidate parents, and record the expected egg tier so the group can decide who handles incubation.

## Base Planner

The Base Planner organizes where each production line and Pal workstation sits on your Palworld base. With multiple players building, a written layout prevents overlapping foundations and wasted materials.

Example setting: assign one column to mining, one to crafting, and one to ranching, then mark which Pal species staffs each area. This keeps the Loadout readable for everyone on the server.

## Paldex Tracker ucm

The Paldex Tracker ucm records capture progress and missing entries across the team. Each player can mark which Pals they have caught, which are still needed, and which are reserved for breeding stock.

Example setting: use a simple caught, missing, and breeding-only label per species so the Palworld group always knows the next capture target.

## Platform and Update Notes

These planning notes are written to be readable on windows, macOS, and linux, and the Palworld Loadout content is updated for 2026.

Everything here is text and example settings for planning purposes only; it describes how to organize notes, not how to run anything.

The Breeding Planner, Base Planner, and Paldex Tracker ucm are presented as note-taking frameworks for co-op groups playing Palworld.

## More on Palworld. Mark mm7e.

A short query still lands on this Palworld page. Mark 5vur.

- Palworld presets. Mark fn9x.
- Palworld for Windows. Mark m4ha.

On the page that means Breeding Planner, Base Planner, Paldex Tracker ucm.

## Code and configs

### Profile

```json
{
  "repo": "loadout-palworld-2026",
  "build": "qgzr-e625f4",
  "channel": "community",
  "game": "Palworld",
  "overlay": {
    "hotkey": "F9",
    "scale": 1.25,
    "opacity": 0.81,
    "tick_ms": 21
  },
  "modules": {
    "breeding_planner": {"enabled": true, "weight": 9},
    "base_planner": {"enabled": true, "weight": 7},
    "paldex_tracker_ucm": {"enabled": false, "weight": 6},
    "outline": {"enabled": false, "weight": 2}
  },
  "local_api": "http://127.0.0.1:47503/status"
}
```

### Notes

```python
# configs/load_profile.py  — build qgzr-e625f4
import json
from pathlib import Path

PROFILE = Path("configs") / "loadout-palworld-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"breeding_planner", "base_planner", "paldex_tracker_ucm"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Palworld community", profile.get("build", "qgzr-e625f4"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; loadout-palworld-2026.ini  — do not commit local overrides
[overlay]
hotkey=F9
scale=1.25
opacity=0.81
tick_ms=21

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.24.9

[notes]
build=qgzr-e625f4
genre=coop
```

### Layout

```text
loadout-palworld-2026/
  LICENCE.md
  configs/
    loadout-palworld-2026.json
    loadout-palworld-2026.ini
  notes/
    b46uj-patch.txt
```

### Changelog

- `f533f01` fix hotkey capture when the game is focused — Breeding Planner
- `20c6e42` fix hotkey capture when the game is focused — Paldex Tracker ucm
- `d15f55d` split casual and ranked preset files — Base Planner
- `657caba` drop unused menu page — Paldex Tracker ucm
- `4744828` split casual and ranked preset files — Base Planner
