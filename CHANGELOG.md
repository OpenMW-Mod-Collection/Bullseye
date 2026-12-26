# Bullseye - Marksman Overhaul (OpenMW)

## 1.4

- Added Bullet Time feature (thx Arrean)
- Removed all GOTOs from the code (thx Arrean)
- Got rid of .omwaddon
- Moved most GMST changes to the settings
- Reworked marksman weapon fatigue drain calculation: bows and crossbows factor in the weapon's max damage and thrown weapons factor in their weight
- Updated the settings page with new settings, renderers and an Arrow Stick check
- Changed how the movement buffs are applied - now they are proper abilities

## 1.3.9

- Fixed attack raising an error if it came with no hit position data

## 1.3.8

- Fixed a regression from the previous update: mod no longer crashes when no weapon is equipped while loading a save

## 1.3.7

- Fixed fatigue drain not stopping when switching weapons mid-animation

## 1.3.6

- Fixed movement debuffs stacking on save/script reload. FOR THE FINAL TIME

## 1.3.5

- Fixed movement debuffs stacking on save/script reload. For sure this time

## 1.3.4

- Fixed movement debuffs stacking on save/script reload

## 1.3.3

- Fixed an issue causing continuous fatigue drain when switching weapons during the crossbow reload

## 1.3.2

- Fixed an error occurring on Near Hits

## 1.3.1

- Added an option to disable damage modifier scaling XP gain

## 1.3

- Moved headshot black- and whitelists to yamls for scalability and future-proofing
- Optimized settings calls
- Ucapped most of the settings
- Fixed near miss aggro

## 1.2

- Made damage multiplier scale the skill gain
- Improved sneak buff and movement debuff handling

## 1.1.10

- Added more early returns to attack handler
- As a result, you shouldn't get headshot SFX when parrying an attack with N'garde

## 1.1.9

- Fixed yet another throwing weapon handling error. Now in the ammo retrieval department

## 1.1.8

- Fixed crossbow reload fatigue drain initiating when changing weapons

## 1.1.7

- Added Chinese translation by oreman

## 1.1.6

- Fixed error spam when holding lockpicks or probes

## 1.1.5

- Fixed throwing weapons throwing errors on ammo retrieval

## 1.1.4

- Made some settings descriptions more verbose and clear
- Fixed movement buffs and debuffs not working _correctly_
- Fixed "Headshot SFX Volume" using checkbox input field instead of number

## 1.1.3

- Fixed movement buffs and debuffs not working
- Minor performance tweaks

## 1.1.2

- Updated to new version of Arrow Stick (still optional, but now it needs to be 1.5 or newer)

## 1.1.1

- Fixed bowstring holding timer executing prematurely

## 1.1

- Added SFX for hitting a headshot
- Added fatigue drain to throwing weapons
- Optimized fatigue drain code a little
- Simplified settings naming

## 1.0

Initial release
