execute unless entity @s[tag=mobs.angry] run return run function mobs:hollow/rasp_low
playsound minecraft:entity.ghast.scream hostile @a ~ ~ ~ 1.8 0.5
playsound minecraft:entity.warden.roar hostile @a ~ ~ ~ 1 1.5
effect give @a[distance=..16,gamemode=!creative,gamemode=!spectator] darkness 3 0 true
