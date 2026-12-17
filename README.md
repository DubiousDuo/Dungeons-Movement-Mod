# Movement Mod

Stamina, sprinting, jumping and WASD movement for Minecraft Dungeons (Steam). A UE4SS Lua mod by DubiousDuo.
Everything is on as soon as the mods load. Offline play.

## Controls

| Move | Control | Stamina |
|---|---|---|
| Roll | your roll key | 30 |
| Sprint | hold Left Shift, or press the left stick | 15 a second |
| Jump | Space | 20 |
| Walk | WASD | none |
| Attack | left click, which no longer walks you | none |

**Move the game's own roll off Space** in its key settings, so Space only jumps.

You have 100 stamina, shown on the roll button. It refills at 10 a second after a 1 second rest. Run dry and you are
exhausted: slower, sweating, and no rolling, jumping or sprinting until you are back to 30.

## Gear

| Gear | Effect |
|---|---|
| Acrobat I to III | rolls and jumps cost 15% to 45% less, sprinting 10% to 30% less |
| Quick Recovery (Multi-Roll) I to III | stamina refills 20% to 40% faster |
| Armour with a longer roll cooldown | rolls cost twice as much |
| Slow melee weapon | you move 10% slower |
| Quick melee weapon | you move 5% faster |

Acrobat is shown as an **Ultimate** enchantment and costs more to upgrade. Multi-Roll becomes common. `rarity.txt`
sets both; the Dungeons Mod Manager applies it when you press Launch.

## Installing

With the [Dungeons Mod Manager](https://github.com/DubiousDuo/Dungeons-Mod-Manager): press **Install UE4SS** if it asks,
add the release zip, and press **Launch**.

By hand: put the `MovementMod` folder in `Dungeons\Binaries\Win64\ue4ss\Mods\` and `MovementModAssets.pak` in
`Dungeons\Content\Paks\~mods\`, then start the game with the Mod Manager's Launch.

## Art and extras

- `Art\` holds the blue Ultimate pictures and videos, edited from the game's own.
- `MovementModAssets.pak`, in the release zip, gives the renamed "Quick Recovery", the yellow icon and the new
  descriptions. It is made from game files, and replaces the English text file, so it clashes with other mods that do.

## Known limits

- In co-op, stamina follows the first player only.
- Relaunch after changing a script. Reloading mods with Ctrl+R can leave you unable to roll.

WASD and the click that stays put were inspired by LetMeMove and LetMeAttack by Stasis, the Shattered (MIT); no code
of theirs is used. MIT licence, see `LICENSE`.

Any art based on Minecraft Dungeons' own belongs to Mojang and isn't covered by this licence.
