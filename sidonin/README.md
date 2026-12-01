# Sidoni

Mecha combat game inspired by *Tsutomu Nihei*'s work.

This document describes the main features and systems for the game.

## Manual

A game manual will be created.
Old school, print format to make into zines.

## Controls

Players control their mecha with:

- arrow keys: movement
- a: left arm action
- b: right arm action
- x: boost
- y: pause menu

## Sorties (missions)


## Mecha

Players have to manage 3 main statuses: health, hull, and ammo.
Before going into a sortie, players setup their mecha for combat.

Mechas are composed of 4 pieces: chassis, legs, and two arms.
Each part has a common set of stats:

- health
- hull

Hull takes damage and regenerates.
Hull damage regenerates after a period not taking damage.
When it hits zero, damage goes straight to mecha health. Reaching zero also makes hull regeneration take longer to recover.
When health hits zero, the mecha is destroyed.

### Legs

Mechas have one pair of legs.
Legs define: acceleration, max speed, max weight.

### Chassis

Mechas have a single chassis.
Chassis define: boost acceleration, boost fuel, hull regeneration speed, hull regen delay.

### Arm

Mechas can have up to 2 arms.
Arms also serve as guns/tools.

There are four types of arms:

- projectile: projectiles are shot in the direction the player is facing. momentum may give a boost to damage
- homing: do less damage than projectiles, but home in on enemies
- melee: highest damage, limited reach
- assist: do something other than direct damage to enemies

## Parts examples

### Arm

- shields: activate when successfully parrying an attack (attack almost on top of shield). possible shield effects
  - fully restore health
  - overclock shield
  - restore ammo
- trap: lay down a trap that stuns enemies (invert controls?)
- shotgun
- laser
- rifle
- machine gun
- hammer
- sword
- homing missile

### Legs

- tank tracks
- bird legs
- legs

### Chassis

- tank
- versitile
- light
