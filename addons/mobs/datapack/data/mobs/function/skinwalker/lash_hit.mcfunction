# Its tongue, up to 6.5 blocks. Whoever it gets is pulled in
tag @s add mobs.locked
tag @s add mobs.attacker
playsound minecraft:entity.frog.tongue hostile @a ~ ~ ~ 2 0.5
scoreboard players set #eye mobs.x 0
execute positioned ~ ~1.5 ~ as @p[gamemode=!creative,gamemode=!spectator,distance=..6.8] run function mobs:skinwalker/lash_at
execute if score #eye mobs.x matches 1 as @a[tag=mobs.struck,limit=1] run damage @s $SKINWALKER_LASH minecraft:mob_attack by @e[type=mannequin,tag=mobs.attacker,limit=1]
execute if score #eye mobs.x matches 1 run scoreboard players set @a[tag=mobs.struck,limit=1] mobs.licked 9
tag @a remove mobs.struck
tag @s remove mobs.attacker
