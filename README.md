# Bullseye - Marksman Overhaul (OpenMW)

Marksman combat shouldn't feel like melee with extra reach.

_Spiritual successor of my [Headshots](https://www.nexusmods.com/morrowind/mods/57406) mod._

Archers should control the battlefield through positioning and distance, while warriors should dominate close combat. Your goal is simple: keep your distance and land your shots.

## Feature List

Getting ahead of myself, the mod makes each marksman weapon type fill a different role depending on their strong and weak sides:

- **Bows** are jacks of all trades, but masters of none
- **Crossbows** are perfect for precision shots, but can easily be overwhelmed by a horde of enemies
- **Throwing weapons** are your mid- to close-range means of defence. They might not scale with distance, but they're also not penalized for it

### Lua Mechanics

**Combat Mechanics** _(affects only the player)_

- Damage multiplier based on attack distance _(does not affect thrown weapons)_
- Headshot damage multiplier
- Marksman skill gain scaled with the final damage multiplier
- Marksman debuff while moving
- Marksman buff while sneaking

**Fatigue System** _(affects only the player)_

Did you notice that in vanilla marksman weapons don't really use any fatigue?

- Bows drain fatigue when drawing the bowstring
- Bows drain fatigue when holding the bowstring too long
- Crossbows drain fatigue when reloading
- Bows' and crossbows' fatigue drain scales with their max damage (how tight is the bowstring)
- Throwing weapons drain fatigue when they are thrown
- Throwing weapons' fatigue drain scales with their weight (how hard it is to yeet them)

**Ammo Economy Rebalance**

Custom chance for ammunition to stick into the victim:

- Arrows / Bolts - 25%
- Thrown weapons - 75%

**~~Bullet~~ Arrow Time**

When out of combat, aiming slows down time based on your Marksman skill.

**AI Behavior** _(optional, requires [Arrow Stick](https://www.nexusmods.com/morrowind/mods/58299))_

Missed arrows now can alert nearby hostile NPCs.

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

Compatible with any marksman weapon mods.

Time slowdown might raise issues with other mods that affect game speed in the same timeframe, but I'll try my best to fix them.

### Load order

Load after Bullseye:

- [N'garde](https://www.nexusmods.com/morrowind/mods/58658) by MrArrean

### Soft Incompatibilities

- [Headshots](https://www.nexusmods.com/morrowind/mods/57406) by me - Already implemented here
- [Sneak Attack Buff (OpenMW Lua)](https://www.nexusmods.com/morrowind/mods/52352) by Solthas - Bullseye penalizes for bowstring holding and SAB rewards. Though, it can be changed in settings

### Requirements

- [Arrow Stick](https://www.nexusmods.com/morrowind/mods/58299) 1.5 or newer - Optional, load order doesn't matter

### Supported Mods (Headshots)

- [Tamriel_Data](https://www.nexusmods.com/morrowind/mods/44537) by PTR Team
- [OAAB_Data](https://www.nexusmods.com/morrowind/mods/49042) by OAAB_Data Team

Headshot black- and whitelists can be expanded by creating new .yaml files in `scripts/Bullseye/headshotConfig`. For details check any .yaml that comes with the mod.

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