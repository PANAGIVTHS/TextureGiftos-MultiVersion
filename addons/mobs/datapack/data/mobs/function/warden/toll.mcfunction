# The bell wakes the dead, and hurts whoever stands too close
tag @s add mobs.locked
playsound minecraft:block.bell.use hostile @a ~ ~ ~ 4 0.5
playsound minecraft:block.bell.resonate hostile @a ~ ~ ~ 2 0.5
particle minecraft:sculk_soul ~ ~2 ~ 2.5 0.6 2.5 0.05 40
function mobs:rig/quake {range:6,damage:$WARDEN_TOLL}
effect give @a[gamemode=!creative,gamemode=!spectator,distance=..12] darkness 3 0 true
execute store result score #dead mobs.x if entity @e[type=mannequin,tag=mobs.ghoul,distance=..40]
execute if score #dead mobs.x matches 3.. run return 0
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..32] rotated ~ 0 positioned ^2 ^ ^3 if block ~ ~1 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:more/raise
