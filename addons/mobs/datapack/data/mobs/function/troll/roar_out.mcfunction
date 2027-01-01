playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 1.6 0.6
execute on passengers if entity @s[tag=mobs.lead] rotated as @s positioned ~ ~2.4 ~ run particle minecraft:cloud ^ ^ ^1.6 0.15 0.15 0.15 0.05 5
effect give @a[distance=..10,gamemode=!creative,gamemode=!spectator] slowness 2 1
