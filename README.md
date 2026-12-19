
GE-Proton SpeedHack

GE-Proton SpeedHack is a custom Steam Play compatibility tool based on GloriousEggroll's GE-Proton with the speedhack functionality from LtSquigs' Proton-SpeedHack integrated into it.
This build retains all the upstream Wine/Proton-staging patches, protonfixes, Media Foundation patches, and FSR/DLSS upgrades from GE-Proton, while adding Cheat Engine-style speedhack capabilities that can be toggled or held via keyboard/gamepad bindings.
Disclaimer:
• This is an unofficial custom build and is not affiliated with or supported by Valve, GloriousEggroll, or LtSquigs. Please do not open bug reports on their repositories for issues encountered with this build.
• Speedhacks are not guaranteed to be stable in all games. Do not use this tool in any online or multiplayer scenario where you would not use Cheat Engine.
• Running non-Steam games outside of Steam is only supported using umu-launcher.

Building from Source

To compile this tool using the GE-Proton build system:
1. Clone the repository with all submodules included:bash
git clone --recurse-submodules <YOUR_REPO_URL>
cd proton-ge-custom
Use code with caution.
2. Add custom patches (if modifying further): Place your .patch files into the patches/ directory and register them in the custom Wine patches section of the staging script.
3. Run the patch script and inspect the output log to ensure there are no patch rejections or errors:bash
./patches/protonprep-valve-staging.sh &> patchlog.txt
grep -i -E "fail|error" patchlog.txt
Use code with caution.
4. Configure and compile from a separate build directory outside the source tree:bash
cd ..
mkdir build && cd build
../proton-ge-custom/configure.sh --build-name=GE-Proton-SpeedHack
make redist &> build.log
Use code with caution.
Once complete, the packaged archive (GE-Proton-SpeedHack.tar.gz) will be located inside the build/ folder.

Installation & Enabling in Steam

1. Extract the compiled .tar.gz archive into your Steam compatibility tools folder:
	• Native Steam / Steam Deck: ~/.steam/steam/compatibilitytools.d/ (or ~/.steam/root/compatibilitytools.d/)
	• Flatpak Steam: ~/.var/app/com.valvesoftware.Steam/data/Steam/compatibilitytools.d/
2. Restart Steam completely.
3. Open a game's Properties -> Compatibility, enable the option to force a specific compatibility tool, and pick your custom build from the dropdown.
4. (Optional for controllers) In Steam Input controller settings for that game, map a controller button to the activation key (Page Up by default).

Using the SpeedHack

You can adjust the speed multiplier, activation mode, and hotkeys globally via JSON files or per-game using environment variables.

1. Global Configuration

Edit speedhack.json inside your installed tool directory, or create a file at ~/.speedhack/speedhack.json:
json
{
  "speed": 3.0,
  "toggle": 1,
  "keys": "ctrl,f1"
}
Use code with caution.
• speed: Any non-zero multiplier (e.g., 2.5 for 2.5x speed, 0.5 for half speed).
• toggle: Set to 0 to require holding the hotkey, or 1 to toggle the speedhack on and off with a single press.
• keys: Between 1 and 4 comma-separated key names.

2. Per-Game Configuration

Override global settings for a single title by adding environment variables to the game's Steam Launch Options:
bash
SPEEDHACK_SPEED=3.0 SPEEDHACK_TOGGLE=1 SPEEDHACK_KEYS=ctrl,f1 %command%
Use code with caution.
Alternatively, save a game-specific JSON file using its Steam AppID at ~/.speedhack/<APP_ID>.json.

3. Supported Key Names

Combine up to 4 keys using lowercase strings:
• Alphanumeric & Function: a-z, 0-9, f1-f12
• Modifiers: shift, control, alt, left_win, right_win, caps_lock
• Navigation & Editing: page_up, page_down, home, end, insert, delete, up, down, left, right, space, enter, tab, back, esc
• Punctuation & Numpad: minus, plus, comma, period, semicolon, quote, tilde, forward_slash, back_slash, left_bracket, right_bracket, num0-num9, add, subtract, multiply, divide, decimal, separator, numlock
(For full details on standard GE-Proton environment variables like HDR, Wayland, or FSR 4, as well as POSIX SIGUSR1/SIGUSR2 signal controls for Decky plugins, refer to the upstream GE-Proton documentation and Proton-SpeedHack documentation.)
