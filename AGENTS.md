# Bullseye — OpenMW Lua mod

No build, test, lint, CI, or package manager. Verification is LuaLS via `.luarc.json` plus in-game OpenMW testing. `.luarc.json` hardcodes `/home/whoisthis/Projects/Cod3x/` stubs and `omw_context_plugin.lua` with LuaJIT; `---@omw-context` annotations are checked by that plugin, so keep them accurate. Tracked text files use CRLF.

## Entry point and context order

`Bullseye.omwscripts` is the wiring manifest; line order matters:
- `MENU`: the four vendored renderers in `utils/` (`multiInput_V1`, `MultiSlider_V1`, `SuperSelect4`, `SuperSlider7`) load before `settingsMenu.lua` (registers page `Bullseye`) and must stay above `settingsGlobal.lua` (`GLOBAL`), which uses all four.
- `PLAYER` `player.lua`: movement/sneak stats, fatigue, animation text keys, Marksman Focus, ammo handler.
- `GLOBAL` `global.lua`: headshot list overrides, ammo creation, near-hit aggro, time scale.
- `LOAD` `load.lua`: GMST overrides. `NPC, CREATURE` `actor.lua`: per-actor hit damage, headshot eligibility, and ammo handler.

## Architecture

- `actor.lua` auto-attaches to every NPC and creature and initializes `headshottable` at load time from actor-derived checks (NPC, `canUseWeapons`, whitelisted creature types). `global.lua` `onActorActive` calls `headshotConfig.HeadshotModelOverride` (from `headshotConfig/parser.lua`) and, only when the actor's mesh stem is in a YAML list, sends `Bullseye_setHeadshottable` to override that value. `headshotConfig/parser.lua` and `logic/ammo.lua` are modules that return tables of functions rather than defining globals.
- `headshotConfig/parser.lua` loads every `*.yaml`/`*.yml` under `scripts/Bullseye/headshotConfig/` via `vfs.pathsWithPrefix`. Entries are lowercase mesh stems; `blacklisted_models` overrides `whitelisted_models`.
- `settingsGlobal.lua` registers `permanentStorage = true` groups on page `Bullseye`, all with `l10n = 'Bullseye'`; add matching keys to `l10n/Bullseye/en.yaml` for new settings. Callers read via `utils/settingsCache.lua` (`settingsCache.new(storage.globalSection(...), async)`), not direct `section:get` in hot paths.
- Cross-context side effects go through events: `Bullseye_setHeadshottable`, `Bullseye_retrieveAmmo`, `Bullseye_hit`, `Bullseye_PlayHeadshotSFX`, `Bullseye_changeTimeScaleForFocus`. Near-hit aggro listens for `ArrowStick_PlaceNewArrow` (optional Arrow Stick 1.5+, gated by `core.contentFiles.has("ArrowStick.omwscripts")`).
- `utils/` is vendored third-party code (Drop-in Utils, Super Settings Renderers, CombatTracker). `multiInput_V1` settings must list every `argument.keys` entry in `default`; it assigns defaults for missing keys onto the read-only settings proxy.

## Gotchas

- README is stale for the in-progress 1.4: `BullseyeGMSTs.omwaddon` was deleted. `load.lua` sets `projectileThrownStoreChance = 0` and applies the `projectileSpeeds` / `thrownSpeeds` settings from `SettingsBullseye_GMSTs` to four projectile speed GMSTs in `onContentFilesLoaded`. Headshot YAMLs live in `scripts/Bullseye/headshotConfig/`, not `scripts/Bullseye/config`.
- `player.lua` `onSave/onLoad` persists movement debuff state and forces Marksman Focus off on load; `onUpdate` re-enforces `marksman.damage >= targetMovementDamage` every frame. Changelog 1.3.4–1.3.6 repeatedly fixed buff/debuff stacking on save/script reload — keep these guards intact.
- `logic/ammo.lua` is annotated `local | player` because both `player.lua` and `actor.lua` require it; thrown weapons use `attack.weapon.recordId` when `attack.ammo` is nil and are detected via `types.Weapon.record(attack.weapon.recordId)` in `logic/ammo.lua` `isThrownWeapon`. `actor.lua` also checks `attack.ngarde_perfectParry` for N'garde compatibility.
