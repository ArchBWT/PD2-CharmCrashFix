# PD2-CharmCrashFix

Lightweight SuperBLT crash fix for **PAYDAY 2** (64-bit Diesel 3.0 / Update 249+) that prevents the C++ `Access violation writing address 0x00000000000000b0` crash in `lib/managers/charmmanager.lua:957` when exiting weapon modification or rotating weapons in the menu.

### What It Fixes

```
Application has crashed: Access violation writing address 0x00000000000000b0
Script stack:
    lib/managers/charmmanager.lua:957
    update() lib/managers/charmmanager.lua:772
    original() lib/setups/setup.lua:893
    original() lib/setups/menusetup.lua:351
```

When exiting weapon customization in the main menu, weapon units are unloaded while `CharmManager:update` still runs menu charm physics on them. This mod skips `CharmManager:update` while in the menu (`not Global.load_level`) — charms remain visibly attached to weapons in the menu and animate normally during heists.

### Requirements

- **[SuperBLT](https://superblt.znix.xyz/)** (Windows or Linux/Proton)

### Installation

1. Download `CharmCrashFix-v1.0.zip` from [Releases](../../releases) (or download/clone this repository).
2. Extract the `CharmCrashFix` folder into your PAYDAY 2 `mods` directory:
   ```
   PAYDAY 2/mods/CharmCrashFix/
   ├── mod.txt
   └── lua/
       └── charmmanager.lua
   ```
3. Launch PAYDAY 2 — no configuration needed.

### License

MIT License — see [LICENSE](LICENSE).
