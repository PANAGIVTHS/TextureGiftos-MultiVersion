playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 2 0.6
playsound minecraft:entity.goat.screaming.ram_impact hostile @a ~ ~ ~ 1 0.5
effect give @a[distance=..10,gamemode=!creative,gamemode=!spectator] slowness 2 1
execute on passengers if entity @s[tag=mobs.lead] rotated as @s rotated ~ 0 positioned ^ ^2.4 ^1.4 run particle minecraft:cloud ~ ~ ~ 0.2 0.2 0.2 0.08 20
execute if entity @s[tag=mobs.enraged] run effect give @s speed infinite 1 true
