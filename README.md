# Bullseye - Marksman Overhaul (OpenMW)

Marksman combat shouldn't feel like melee with extra reach.

_Spiritual successor of my [Headshots](https://www.nexusmods.com/morrowind/mods/57406) mod._

Archers should control the battlefield through positioning and distance, while warriors should dominate close combat. Your goal is simple: keep your distance and land your shots.

## Feature List

### Lua Mechanics

**Combat Mechanics** _(affects only the player)_

- Damage multiplier based on attack distance _(does not affect thrown weapons)_
- Headshot damage multiplier
- Marksman skill gain scaled with the final damage multiplier
- Marksman debuff while moving
- Marksman buff while sneaking

**Fatigue System** _(affects only the player)_

- Bows drain fatigue when drawing the bowstring
- Bows drain fatigue when holding the bowstring too long
- Crossbows drain fatigue when reloading
- Throwing weapons drain fatigue when they are thrown

**Ammo Economy Rebalance**

Custom chance for ammunition to stick into the victim:

- Arrows / Bolts - 25%
- Thrown weapons - 75%

**~~Bullet~~ Arrow Time**

When out of combat, aiming slows down time based on your Marksman skill/

**AI Behavior** _(optional, requires [Arrow Stick](https://www.nexusmods.com/morrowind/mods/58299))_

- Missed arrows can alert nearby hostile NPCs

And, of course, every value is configurable.

### GMST Edits

**Faster Marksman Projectiles**

- fProjectileMinSpeed: 400 -> 1000
- fProjectileMaxSpeed: 3000 -> 8000
- fThrownWeaponMinSpeed: 300 -> 1000
- fThrownWeaponMaxSpeed: 1000 -> 4000

**Ammo Economy Rebalance** _(since it is replaced with Lua)_

- fProjectileThrownStoreChance: 25 -> 0

## Feature Details

### Headshots

A headshot counts if an actor is hit within the top 85% of their bounding box. Not every creature can be headshot, but most humanoid-looking actors can, including:

- NPCs
- Creatures that can wield weapons
- Humanoid creatures
- Daedra
- Undead
- Everyone else who is manually whitelisted

The detection list is mostly dynamic, so some modded creatures might produce false positives from time to time. If you notice something off, make sure to report it to me.

## Compatibility

Safe to install, update, or delete mid-playthrough.

Compatible with any mods.

If there is a mod in your modlist that affects the `fProjectileThrownStoreChance` GMST, `BullseyeGMSTs.omwaddon` needs to be loaded after it. While it is not critical, you might experience ammo duplication in corpses. TL;DR: load `BullseyeGMSTs.omwaddon` after any combat-affecting mods or simply last.

### Load order

Mods which need to be loaded after Bullseye:

- [N'garde](https://www.nexusmods.com/morrowind/mods/58658) by MrArrean

### Soft Incompatibilities

- [Headshots](https://www.nexusmods.com/morrowind/mods/57406) by me - Already implemented here
- [Sneak Attack Buff (OpenMW Lua)](https://www.nexusmods.com/morrowind/mods/52352) by Solthas - Bullseye penalizes for bowstring holding and SAB rewards. Though, it can be changed in settings
- [Projectile Overhaul - Modular](https://www.nexusmods.com/morrowind/mods/43195) by Mr.Magic - "Faster Projectiles" and "Recovery Chance" modules will override the GMST changes made by Bullseye if loaded after the Bullseye. Same goes for the merged version

### Requirements

- [Arrow Stick](https://www.nexusmods.com/morrowind/mods/58299) 1.5 or newer - Optional, load order doesn't matter

### Supported Mods (Headshots)

- [Tamriel_Data](https://www.nexusmods.com/morrowind/mods/44537) by PTR Team
- [OAAB_Data](https://www.nexusmods.com/morrowind/mods/49042) by OAAB_Data Team

Headshot black- and whitelists can be expanded by creating new .yaml files in `scripts/Bullseye/config`. Here's a schema example:

```yaml
# all fields are optional
whitelisted_models:
  - pc_minotaur_01
  - pc_minotaur_02
blacklisted_models:
  - tr_skeleton_headless
```

### Recommendations

- [Arrow Stick](https://www.nexusmods.com/morrowind/mods/58299) by me and DaisyHasACat
- [Sneak Fatigue Drain (OpenMW)](https://www.nexusmods.com/morrowind/mods/58433) by me
- [Ammo Count HUD (OpenMW)](https://www.nexusmods.com/morrowind/mods/58307) by me
- [Smart Ammo for OpenMW-Lua](https://www.nexusmods.com/morrowind/mods/51274) by johnnyhostile
- [Take Cover (OpenMW)](https://www.nexusmods.com/morrowind/mods/54976) by mym
- [Cast onStrike Bow and Crossbow (openMW)](https://www.nexusmods.com/morrowind/mods/57329) by ComeBESNIER
- [UNCALCULATED LEVELED CREATURES FIX AND YOU CAN ACTUALLY GET ENCHANTED ARROWS AFTER LEVEL 5](https://www.nexusmods.com/morrowind/mods/51717) by concit
- [Enchanter's Quiver - Arrows and Projectiles Enchant Capacity](https://www.nexusmods.com/morrowind/mods/58121) by 6moonless
- A zoom mod:
  - [Hawk3ye - OpenMW Zooming](https://www.nexusmods.com/morrowind/mods/57125) by S3ctor - Simple keybind, can be activated at any time (author's choice)
  - [Marksman's Eye](https://www.nexusmods.com/morrowind/mods/51141) by johnnyhostile - Automatic, quest-locked, requires having a special ring to be equipped
  - [Bow Aim Activate (OpenMW Lua)](https://www.nexusmods.com/morrowind/mods/52332) by Solthas - Simple keybind, scales with Marksman skill, can be activated only while holding a marksman weapon

## Credits

**Sosnoviy Bor** - Author  
**Arrean** - Code contribution (Marksman Focus)  
**DaisyHasACat** - Logic behind headshots and initial inspiration ([Ranged Headshot](https://modding-openmw.gitlab.io/ranged-headshot/))  
**Axemagister** - Inspiration ([N'wah Shooter](https://www.nexusmods.com/morrowind/mods/49657))  
**Merlord** - Inspiration ([Realistic Archery](https://www.nexusmods.com/morrowind/mods/51473))  
**Cybvep** - Help with creature headshot whitelist

<div align="center">

*Powered by [Super Settings Renderers](https://www.nexusmods.com/morrowind/mods/59673) and [Drop-in Utils](https://www.nexusmods.com/morrowind/mods/60374)*

</div>