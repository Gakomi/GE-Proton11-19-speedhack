# GE-Proton SpeedHack

**GE-Proton SpeedHack** is a custom Steam Play compatibility tool combining [GE-Proton](https://github.com) with the speedhack patches from [Proton-SpeedHack](https://github.com).

This build keeps the upstream Wine/Proton-staging updates, game fixes, media patches, and upscaler upgrades from GE-Proton while adding Cheat Engine-style speed controls triggered via keyboard or controller bindings.

> **Disclaimer:**
> * This is an unofficial custom build not affiliated with Valve, GloriousEggroll, or LtSquigs. Please do not report issues from this build on their issue trackers.
> * Speedhacks can cause instability in some titles. Never use this tool in online or multiplayer games where Cheat Engine is prohibited.

---

## Building from Source

To compile this build using the GE-Proton build system:

1. **Clone your repository** along with its submodules:
   ```bash
   git clone --recurse-submodules <YOUR_REPO_URL>
   cd proton-ge-custom
   ```
2. **Add custom patches** (optional): Place `.patch` files inside `patches/` and add them to the staging patch script.
3. **Apply patches** and verify the log has no errors:
   ```bash
   ./patches/protonprep-valve-staging.sh &> patchlog.txt
   grep -i -E "fail|error" patchlog.txt
   ```
4. **Configure and build** from an external build directory:
   ```bash
   cd ..
   mkdir build && cd build
   ../proton-ge-custom/configure.sh --build-name=GE-Proton-SpeedHack
   make redist &> build.log
   ```
   When finished, your packaged archive (`GE-Proton-SpeedHack.tar.gz`) will be inside `build/`.

---

## Installation & Setup in Steam

1. Extract the compiled `.tar.gz` archive into your Steam compatibility tools directory:
   * **Native Steam / Steam Deck:** `~/.steam/steam/compatibilitytools.d/` (or `~/.steam/root/compatibilitytools.d/`)
   * **Flatpak Steam:** `~/.var/app/com.valvesoftware.Steam/data/Steam/compatibilitytools.d/`
2. Restart Steam completely.
3. Open a game's **Properties** -> **Compatibility**, check **Force the use of a specific Steam Play compatibility tool**, and choose your custom build.
4. *(Optional)* In Steam Input controller settings for that game, bind a gamepad button to your activation key (`Page Up` by default).

---

## SpeedHack Configuration

Configure the speed multiplier, activation mode, and hotkeys globally via JSON or per game via launch options.

### Global Settings
Edit `speedhack.json` inside your installed compatibility tool folder, or create `~/.speedhack/speedhack.json`:

```json
{
  "speed": 3.0,
  "toggle": 1,
  "keys": "control,f1"
}
```

* **`speed`**: Non-zero multiplier (e.g., `2.5` for 2.5x speed, `0.5` for half speed).
* **`toggle`**: `0` to hold the hotkey for activation, or `1` to toggle on/off with one press.
* **`keys`**: 1 to 4 comma-separated lowercase key names.

### Per-Game Settings
Override global settings for a specific game in its Steam **Launch Options**:

```bash
SPEEDHACK_SPEED=3.0 SPEEDHACK_TOGGLE=1 SPEEDHACK_KEYS=control,f1 %command%
```

You can also create a per-game JSON config at `~/.speedhack/<APP_ID>.json`.

### Key Names Reference
Combine up to 4 lowercase key identifiers:
* **Letters, Numbers & F-Keys:** `a`-`z`, `0`-`9`, `f1`-`f12`
* **Modifiers:** `shift`, `control`, `alt`, `left_win`, `right_win`, `caps_lock`
* **Navigation & Controls:** `page_up`, `page_down`, `home`, `end`, `insert`, `delete`, `up`, `down`, `left`, `right`, `space`, `enter`, `tab`, `back`, `esc`
* **Symbols & Numpad:** `minus`, `plus`, `comma`, `period`, `semicolon`, `quote`, `tilde`, `forward_slash`, `back_slash`, `left_bracket`, `right_bracket`, `num0`-`num9`, `add`, `subtract`, `multiply`, `divide`, `decimal`, `separator`, `numlock`

*(For standard GE-Proton environment variables or POSIX `SIGUSR1`/`SIGUSR2` signal controls, see the [GE-Proton README](https://github.com) and [Proton-SpeedHack README](https://github.com).)*
