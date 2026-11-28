# Pactum (prototype)

A small top-down survival shooter I prototyped in Godot over a few days, to try one idea: every 15 seconds
the game stops and offers you two pacts. Each pact has a good side and a bad side, and you have to take one.

This is a learning prototype, not a finished game. It's playable, but rough, and some pacts don't do what
their card says yet (see [What isn't done](#what-isnt-done)).

![The player kites a crowd of lost souls, then picks a pact](docs/gameplay.gif)

## The idea

Lost souls come at you from every side and you shoot them. That part is just there so the pacts have
something to change. The pact is the game: "+21% damage, but +36% damage taken" or "+30% damage, but +32%
enemy health". Nothing is free, and since the pacts keep coming, a run should slowly turn into something
absurd: a very fast player in a screen full of enemies, or a glass cannon that dies in two hits.

![Two pacts offered after 15 seconds](docs/pact-choice.png)

## How to play

| Key | Does |
| --- | --- |
| WASD | move (read by position, so ZQSD on AZERTY) |
| Mouse | aim |
| Left click or Space | shoot |
| Mouse wheel | zoom in and out |
| R | restart |
| Esc | quit |

When the pact screen opens, click the card you want. You have 3 lives: losing all your health costs one
and gives your health back, and losing the last one starts a new run.

## What I built

- **Stats that go through one place.** No character reads its own stats directly. They ask the
  `StatsDirector` autoload, which keeps a multiplier per character and per stat (damage dealt, damage
  taken, move speed, attack speed). A pact only has to change a multiplier and every character follows.
- **Pacts made from definitions.** `effect_definitions.gd` lists the effects a pact can roll, with a
  name, a text like `+{value}% damage`, a target and a stat. `EffectFactory` picks one good and one bad
  definition and rolls a strength between 5% and 100%. A quarter of the effects are temporary and last 10
  to 30 seconds; those lean towards strong values, the permanent ones towards weak values.
- **Effects that undo themselves.** A temporary effect is kept by `EffectManager` until it runs out,
  then removes itself: a multiplier divides back by what it multiplied, a spawn effect puts back the
  value it replaced.
- **Spawning around the camera.** `SpawnDirector` holds the spawn settings of each enemy type (on or off,
  interval, how many), which pacts can also change. `EnemySpawner` reads them every frame and drops
  enemies just outside the visible area, whatever the zoom.
- **The small things that make hits readable:** a hit flash shader, enemies bouncing back when hit,
  damage numbers that pop and fall, and a ground that repeats forever with `Parallax2D`.

## What was hard

- **Is a bonus good or bad?** "+X% damage" is good on the player and bad on an enemy. "-X% movement speed"
  is the opposite. I ended up with one rule in `EffectFactory`: a good effect raises the player's stats and
  lowers the enemies', a bad one does the reverse. It doesn't work for every stat yet (see below), which
  is the main thing I'd change.
- **Shared resources.** The enemies' stats are a `.tres` resource, and at first every enemy shared the
  same one, so they all shared the same health. Marking it `resource_local_to_scene` gives each enemy its
  own copy.
- **Pausing for the pact.** The pact screen pauses the whole tree, so the screen itself is set to keep
  processing while the fight and the timers stop behind it.

## What isn't done

- "+X% damage taken" actually lowers the damage you take: the rule above flips it the wrong way for a
  stat where higher is worse.
- "+X% enemy health" does nothing: the enemy health multiplier is never read.
- "Encroaching Swarm" turns on lost souls, which are already on, so it does nothing either.
- There is only one enemy. The hell hound and the demon exist in the code but reuse the lost soul scene,
  and they are off at the start.
- Pacts don't get stronger over time, so a run never reaches the absurd part of the idea. There is no
  score screen, no sound, no menu, and the pact cards are plain grey panels.

I later started a rewrite of the effect system with hitbox and hurtbox components, three real enemies
and effects defined in resources, but it isn't finished and isn't in this repo.

## Running it

Open `project.godot` with [Godot 4.5](https://godotengine.org/download/) or newer and press F5.

- `characters/`: the player, the bullet, the lost soul, and the stats resource they share
- `effects/`: the effect classes (multiplier, spawn), the pact, and the list of definitions
- `autoloads/`: the directors, the effect factory and manager, the run state, damage numbers
- `ui/`: the HUD and the pact cards
- `core/`: the main scene and the enemy spawner
- `shaders/`: the hit flash
- `assets/`: sprites (with the Aseprite file), the cursor and the ground tiles

## Credits

The sprites and the cursor are mine. The two ground tiles are a placeholder I drew for this version.
The code is under the MIT license.
