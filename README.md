# You're Grounded

Have your animals started levitating in their pens? No wings, no pilot's license, no explanation - just livestock hanging around in the air like gravity is optional.

You're Grounded fixes that. It gives floating animals a firm reminder that hooves belong on grass, not several meters above it.

## Features

- Fixes husbandry animals that float above sloped or uneven terrain
- Increases the placement raycast distance when husbandries load, so animals snap back down to the ground
- Works with any animal pen: base game, DLC, or modded
- No setup required - just install and go

## How It Works

FS25 positions each pen animal by raycasting straight down from the navmesh onto the pen's positioning floor, but only within the pen's `placementRaycastDistance`. When a pen's flat navmesh sits more than that distance above the terrain at the low end of a slope, the raycast finds no floor and the animal stays stuck at navmesh height - "flying".

You're Grounded raises that raycast distance on every husbandry as it loads, so animals can find the terrain and settle where they belong.

## Installation

### From GitHub Releases
1. Download the latest release from [Releases](https://github.com/rittermod/FS25_YoureGrounded/releases)
2. Place the `.zip` file in your mods folder:
   - **Windows**: `%USERPROFILE%\Documents\My Games\FarmingSimulator2025\mods\`
   - **macOS**: `~/Library/Application Support/FarmingSimulator2025/mods/`
3. Enable the mod in-game

### Manual Installation
1. Clone or download this repository
2. Copy the `FS25_YoureGrounded` folder to your mods folder
3. Enable the mod in-game

## Usage

Install and enable the mod, then load your savegame. Floating animals are corrected automatically the next time their pen loads - no keybindings or menus to configure.

## Compatibility

- **Game Version**: Farming Simulator 25
- **Multiplayer**: Supported
- **Platform**: PC (Windows/macOS)

## Changelog

### 1.0.0.0
- Initial release

## License

This mod is provided as-is for personal use with Farming Simulator 25.

## Credits

- **Author**: [Ritter](https://github.com/rittermod)

## Support

Found a bug or have a feature request? [Open an issue](https://github.com/rittermod/FS25_YoureGrounded/issues)
